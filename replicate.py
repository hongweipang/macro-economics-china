"""Python 3 + NumPy. Run python replicate.py in this folder. No network required."""
from pathlib import Path
import numpy as np
P=Path(__file__).resolve().parent

def random_js(seed):
    mask=2**32-1
    while True:
        seed=(seed+0x6D2B79F5)&mask
        t=((seed ^ (seed>>15))*(1|seed))&mask
        t^=(t+(((t^(t>>7))*(61|t))&mask))&mask
        yield ((t^(t>>14))&mask)/2**32

def hp(y,lam):
    D=np.diff(np.eye(len(y)),n=2,axis=0)
    return np.linalg.solve(np.eye(len(y))+lam*D.T@D,y)

def fit(y,*xs):
    X=np.column_stack([np.ones(len(y)),*xs])
    b=np.linalg.lstsq(X,y,rcond=None)[0]
    e=y-X@b
    return b,np.sqrt(np.diag(np.linalg.inv(X.T@X))*(e@e)/(len(y)-len(b)))

def growth(alpha=.5,delta=.096):
    u=random_js(20261214)
    g=np.array([v/100+(next(u)-.5)*.018 for v in [9.4]*10+[9.9]*10+[10.6]*8+[9.4]*4+[7.4]*4+[6.6]*4])
    y=100*np.cumprod(1+g)/(1+g[0])
    inv=y*(.30+.0055*np.arange(40))
    labor=np.array([(1.15-.018*i)/100+(next(u)-.5)*.004+(1.4-.01*i)/100 for i in range(40)])
    k=[inv[0]/(.09+delta)]
    for v in inv[1:]: k.append((1-delta)*k[-1]+v)
    c=alpha*np.diff(np.log(k))
    l=(1-alpha)*labor[1:]
    return 100*np.mean(np.stack([c,l,np.diff(np.log(y))-c-l])[:,-12:],axis=1)

def shocks(supply=.5,demand=-.8):
    u=random_js(20080101)
    z=np.array([.9*np.sqrt(-2*np.log(max(next(u),1e-9)))*np.exp(2j*np.pi*next(u)) for _ in range(220)])
    return np.round(np.column_stack([z.real,supply*z.real,.8*z.imag,.8*demand*z.imag]),2)

def advanced():
    print('07 K L TFP',growth())
    print('08 supply, demand coordinates',shocks()[:3])
    print('09 consumption, year 40',100*(1+(.04-.02)/2)**40)
    i=np.arange(40)
    y=8+.075*i+.055*np.sin(i/2.7)+.022*np.sin(i/1.35+1.1)
    print('10 log gaps',100*(y-hp(y,100)))
    print('11 premium (bp)',45*(60/30)**1.8)
    relative=100*1.03**np.arange(21)
    print('12 fixed basket',.3*100+.7*relative)

def empirical():
    y,x=np.loadtxt(P/'example.csv',delimiter=',',skiprows=1,usecols=(1,2),unpack=True)
    print('mean, sd, corr',y.mean(),y.std(ddof=1),np.corrcoef(y,x)[0,1])
    b,s=fit(y,x)
    print('OLS',b,s,'95% slope interval, df=46',b[1]+np.array([-1,1])*2.012895599*s[1])
    print('HP, last period',hp(y,6.25)[-1])
    dy=np.diff(y)
    b,s=fit(dy[1:],y[1:-1],dy[:-1])
    print('ADF(1)',b[1]/s[1])
    B=np.array([fit(v[1:],y[:-1],x[:-1])[0] for v in (y,x)])
    print('VAR coefficients',B)
    print('responses',np.array([np.linalg.matrix_power(B[:,1:],i)[:,0] for i in range(11)]))
    y,g,t=np.loadtxt(P/'did.csv',delimiter=',',skiprows=1,usecols=(1,2,3),unpack=True)
    print('DID',sum((2*a-1)*(2*b-1)*y[(g==a)&(t==b)].mean() for a in [0,1] for b in [0,1]))

if __name__=='__main__':
    advanced()
    empirical()

