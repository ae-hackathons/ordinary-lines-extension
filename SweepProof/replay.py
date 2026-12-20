"""Build the Lean kernel certificates. Only the checked-in Lean files are inputs."""
import os, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
def run(name):
    t=time.monotonic()
    res=subprocess.run(['lean','-j1','-DwarningAsError=true','-M2300','-o',name+'.olean',name+'.lean'],
        env=dict(os.environ,LEAN_PATH='.'),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    print(name, res.returncode, round(time.monotonic()-t,2),res.stdout.strip(),flush=True)
    res.check_returncode()
def par(names):
    with ThreadPoolExecutor(max_workers=int(os.environ.get("JOBS","2"))) as pool:
        outputs=[pool.submit(run,k) for k in names]
        for result in as_completed(outputs):
            result.result()
if __name__=='__main__':
    for mod in ('Search','Packed','Rotation','Sound','Sequence','Pairs','Raw','Recut'):
        run(mod)
    par([f'Rows{m}' for m in range(3,15)])
    par([f'Proof3Part{i}' for i in range(12)] + [f'Proof{m}Part{i}' for m in [4,5] for i in range(2)] +
        [f'Check{m}' for m in range(6,15)])
    par(['Check3','Check4','Check5'])
    run("Fifteen")
