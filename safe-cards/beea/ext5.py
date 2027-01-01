# ext5.py: a Safe whose Allowance Module delegate is a Parcel payroll contract (0xe30ed74c)
PD='0x31d3d5c39938ab2b82dd9e2ede9cf35a8af7fc51';PI='0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
def PARCEL(a,x,n,t):
    US='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';AP=[y if isinstance(y,str) else '0x'+y.hex() for y in decode(['address[]'],bytes.fromhex(call(PD,cd('getApprovers()'))[0][2:]))[0]];th=int(call(PD,cd('threshold()'))[0],16);assert th==2 and len(AP)==3
    slot=None
    for k in range(0,400):
        s='0x'+keccak(encode(['address','uint256'],[AP[0],k])).hex()
        if int(rpc('eth_getStorageAt',[PD,s,B])['result'],16): slot=k;break
    assert slot is not None
    bal=int(call(US,cd('balanceOf(address)',['address'],[a]))[0],16);NO=2**40
    leaf=call(PD,cd('encodeTransactionData(address,address,uint256,uint64)',['address','address','uint256','uint64'],[ZZ,US,bal,NO]))[0]
    dg=call(PD,cd('generateTransactionHash(bytes32)',['bytes32'],[bytes.fromhex(leaf[2:])]))[0];assert leaf and dg,(leaf,dg)
    K2=KEYS[:2];sg=[Account._sign_hash(bytes.fromhex(dg[2:]),k.key) if hasattr(Account,'_sign_hash') else Account.unsafe_sign_hash(bytes.fromhex(dg[2:]),k.key) for k in K2]
    def pay(m): return cd('executePayroll(address[],address[],uint128[],uint64[],bytes32[][][],bytes32[],bytes[])',['address[]','address[]','uint128[]','uint64[]','bytes32[][][]','bytes32[]','bytes[]'],[[ZZ],[US],[bal],[NO],[[[]]*m],[bytes.fromhex(leaf[2:])]*m,[bytes(z.signature) for z in sg[:m]]])
    st={'0x'+keccak(encode(['address','uint256'],[k.address,slot])).hex():'0x'+f'{1:064x}' for k in K2}
    OV={PD:{'stateDiff':st}};dd=pay(2);r=call(PD,dd,OV);assert r[0]=='0x',r;assert call(PD,dd)[0] is None;assert True
    c=modl(a,x['mods'],'one module is enabled, the Allowance Module')
    dl=cd('getDelegates(address,uint48,uint8)',['address','uint48','uint8'],[a,0,50])
    c+=q('delegates',[f'call: "{ALM}"',f'data: "{dl}"',f'is: "{call(ALM,dl)[0]}"'],'every delegate the Allowance Module lists for this Safe','what, notes')
    c+=q('delegate-owner',[f'call: "{PD}"','fn: "owner()(address)"',f'is: "{a}"'],"the delegate is a payroll contract; its owner, whom it pays for, is this Safe",'what, action, notes')
    for tk,sy,am in((US,'usdc','10,000,000 USDC'),('0x25f8087ead173b73d6e8b84329989a8eea16cf73','ygg','50,000,000 YGG'),(NIL,'eth','500 ETH')):
        v=decode(['uint256[5]'],bytes.fromhex(call(ALM,cd('getTokenAllowance(address,address,address)',['address']*3,[a,PD,tk]))[0][2:]))[0]
        c+=q('allowance-'+sy,[f'call: "{ALM}"','fn: "getTokenAllowance(address,address,address)(uint256[5])"',f'args: ["{a}", "{PD}", "{tk}"]',f'is: [{", ".join(map(str,v))}]'],f'the payroll contract may send {am} a month','what, action, notes')
    c+=q('approvers',[f'call: "{PD}"','fn: "getApprovers()(address[])"','is: ['+', '.join(f'"{y}"' for y in AP)+']'],'the three accounts that approve payments there','what, action, notes')+q('approvers-need',[f'call: "{PD}"','fn: "threshold()(uint128)"','is: 2'],'two of them are enough','what, justification, action, notes')
    for i,y in enumerate(AP,1): c+=plain(f'approver-{i}',y,'this approver'+(', also an owner,' if y.lower() in x['o'] else '')+' has no code')
    c+=q('approver-ecdsa',[f'source: "{PI}"','file: contracts/ParcelPayroll.sol','line: 637','has: "return digest.recover(v, r, s);"'],"an approver's signature is recovered with ECDSA",'what, notes')
    c+=q('payroll-slot',[f'storage: "{PD}"','slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"',f'is: "0x{"0"*24}{PI[2:]}"'],'the payroll contract runs the code cited','notes')
    ov=['override:',f'  "{PD}":','    stateDiff:']+[f'      "{k}": "{v}"' for k,v in st.items()]
    c+=q('payroll-run',[f'call: "{PD}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"']+ov+['is: "0x"'],f"with two test keys as approvers, their signatures send all {bal/1e6:,.0f} USDC of the Safe to a stranger",'what, justification, notes')
    c+=q('payroll-refused',[f'call: "{PD}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'with the real approvers the same signatures are refused','notes')
    d1=pay(1);
    c+=off(a,ALM)
    return c,f"Two of three payroll approvers, one of them an owner, can send up to 10,000,000 USDC and 500 ETH a month alone.","Disable the Allowance Module, or give the payroll contract post-quantum approvers; then "+SWAPA,'disable the module',"- The payroll contract 0x31d3d5c3 is a second way in, with fewer keys. It is the Allowance Module's only delegate and pays on two of three approvers' signatures (approvers, payroll-run). That reaches all the USDC and ETH here at once, and YGG, but not the USDT. Swapping the owners leaves it open. No guard is set."
EXT['0xe30ed74c6633a1b0d34a71c50889f9f0fdb7d68a']=PARCEL
