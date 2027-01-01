src=open('acc.py').read();exec(src[:src.index("EP='0x1a44")])
M='0x719fb18e31287ab36771ab3038575253502e41ab'
r=mc([(M,cd('txCooldown()')),(M,cd('avatar()')),(M,keccak(text='getModulesPaginated(address,uint256)')[:4]+encode(['address','uint256'],[F1,10]))]);print(nu(r[0]),ad(r[1]));ms=decode(['address[]','address'],r[2][1])[0];print(ms)
for m in ms: print(json.dumps(acct(m)))
