import sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import *
import json,collections
C=json.load(open('/tmp/w14/cset.json'));K={c['a']:k for k,c in C.items()};L3=json.load(open('/tmp/w14/fl/l3.json'));OW=json.load(open('/tmp/w14/pay/c_own.json'));OW.update(json.load(open('/tmp/w14/pay/b/c_own.json')))
H={'dab45322':'0xd5d7ce94f55d72731f3fb49e37e82631e210879bf557e339a3d368068795cf04 0xaa6becc6c1aeab5a0f825f99961a517bb97291c82d507900ccda880aa4530705 0x3ae0f2b98d3768443cc932dd39d7b08155c14225d2928fd4322b7b4fbc8453fd','4523d43c':'0x017a2a32076b2932a75c3f6b8d6402bb73a959ef061c7c3d35fe2dd9c4ab4c86','ab4c505e':'0x51ca15e3303530fba8dd17359305467e4e595d9381535aef76fbb8518f70a563','0621728d':'0x038d1b45ae90ba19f5daf819d39ce24b0c4495950dbe95ac57c8c780a1274ad8 0x8748232b641bfa1440eadd8df72e8068cb2e5f8cd0bda7ba8d95051faa4cf4be 0x22ff109ff4ac0b65287f7af6104896a4c1dabfa4afa3d9c3b4e7aa5b8f2e839b 0x64e711c84469b85d63a962cd8a5f046048cf1911813e12883d78561e38663dfc','4bd5db10':'0xcc26ec85d3750cf0fd08546fd7d80e77984524802f6ff96dfe6079d6269edd53 0xe21f25395796e31ed5dad7de3607e2b6ffa3097c3c27d60c995ccb52013c9d40 0x3c478c5e741e37fb6052b5912cd967367518fdbd3ee2c0330070cdcab56259ef','27f0e8be':'0x3655a77982d4e4f1d3e4d4adcf87a8c753089d11d00f15ed9f2d585f8ee6e5c9 0x6d95a0ef65e72baf48711a8491716989fc49c149f63287ce14da733e432d217b','488fb837':'0xfe7682e4029c73324788132cb93d44d465c0fc7f4c3169c51c573fd4ddc426da','ac665a44':'0x4ecfd9926149f7034961052496341890ab0ab8066632809f94ead6187ea264cd'}
for x,hs in H.items():
    a=[a for a in K if a.startswith('0x'+x)][0];ow=set(OW[a]);fm=set((L3.get(a)or{}).get('former',{}));d=json.load(open(f'/tmp/w14/pay/{a}.json'));print('##',K[a],C[K[a]]['w'])
    for h in hs.split():
        t=rr('eth_getTransactionByHash',[h]);s=t['from'];to=t['to']
        print('  ',int(t['blockNumber'],16),s[:10],'OWNER' if s in ow else 'FORMER' if s in fm else '','->',to[:10],'(the Safe)' if to==a else '',int(t['value'],16)/1e18,t['input'][:10])
    out=collections.Counter()
    for t in d['tx']+d['int']:
        if t['from']==a and t.get('isError')!='1' and int(t['value'])>10**19: out[t['to'][:10]]+=int(t['value'])/1e18
    print('   ETH out of the Safe:',[(p,round(v)) for p,v in out.most_common(6)])
