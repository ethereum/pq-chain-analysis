import json,os
A="0x6f07df7ca5e9469cff3a2546a6d4073e1e06a28c"
L=f"https://etherscan.io/address/{A}#code"
v=dict(l.strip().split("=",1) for l in open("vals.txt") if "=" in l)
Z="0x"+"00"*32
DEP="0x"+__import__("Crypto.Hash.keccak",fromlist=["x"]).new(digest_bits=256,data=b"DEPOSITOR_ROLE").hexdigest()
OK="0x"+"0"*62+"20"+"0"*64
checks=[
 {"id":"ecdsa","source":A,"file":"contracts/common/NativeMetaTransaction.sol","line":78,"has":"signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);","says":"verify accepts only when ecrecover of the typed hash equals the user named in the call"},
 {"id":"relay","source":A,"file":"contracts/common/NativeMetaTransaction.sol","line":47,"has":"address(this).call(abi.encodePacked(functionSignature, userAddress));","says":"executeMetaTransaction calls the token itself with the signer's address appended"},
 {"id":"msgsender","source":A,"file":"contracts/common/ContextMixin.sol","lines":[5,13],"has":"sender = msg.sender;","says":"the sender is msg.sender unless the call comes from the token itself, then the appended address"},
 {"id":"override","source":A,"file":"contracts/child/ChildMintableERC1155.sol","line":142,"has":"return ContextMixin.msgSender();","says":"_msgSender, used by the transfer, approval, burn and role checks, is that relay-aware sender"},
 {"id":"direct-src","source":A,"file":"contracts/lib/ERC1155Upgradeable.sol","line":152,"has":"_operatorApprovals[_msgSender()][operator] = approved;","says":"setApprovalForAll acts on the caller with no signature"},
 {"id":"transfer-src","source":A,"file":"contracts/lib/ERC1155Upgradeable.sol","line":181,"has":"from == _msgSender() || isApprovedForAll(from, _msgSender()),","says":"safeTransferFrom lets the holder or its operator move tokens by a direct call"},
 {"id":"exec-ok","call":A,"data":v["D"],"is":OK,"says":"a valid relayed setApprovalForAll signed by a fresh key is accepted at the block"},
 {"id":"exec-wrong","call":A,"data":"0x0c53c51c"+"00"*12+"33"*20+v["D"][10+64:],"reverts_with":"Signer and signature do not match","says":"the same signature naming another user is refused"},
 {"id":"exec-code","call":A,"data":v["D"],"override":{v["U"].lower():{"code":"0x631626ba7e60e01b5f5260205ff3"}},"is":OK,"says":"the relayed call is accepted today with ERC-1271-answering code at the signer, so the token never asks the account"},
 {"id":"direct-approve","call":A,"fn":"setApprovalForAll(address,bool)()","args":["0x1111111111111111111111111111111111111111",True],"from":"0xca11bde05977b3631167028862be2a173976ca11","is":None,"says":"an account that has code sets an approval by calling the token directly"},
 {"id":"mc-code","code":"0xca11bde05977b3631167028862be2a173976ca11","is":"contract","bytes":3808,"says":"the caller used for the direct call has contract code"},
 {"id":"init-slot","storage":A,"slot":"0x0","is":"0x0","says":"the initializer's flag in slot 0 is unset: initialize has never run here"},
 {"id":"init-src","source":A,"file":"contracts/child/ChildMintableERC1155.sol","lines":[43,44],"has":"_setupRole(DEPOSITOR_ROLE, childChainManager);","says":"initialize grants the admin and depositor roles"},
 {"id":"admin-count","call":A,"fn":"getRoleMemberCount(bytes32)(uint256)","args":[Z],"is":0,"says":"no account holds the admin role"},
 {"id":"depositor-count","call":A,"fn":"getRoleMemberCount(bytes32)(uint256)","args":[DEP],"is":0,"says":"no account holds the depositor role"},
 {"id":"mint-revert","call":A,"fn":"mint(address,uint256,uint256,bytes)()","args":["0x3333333333333333333333333333333333333333",1,1,"0x"],"from":"0x3333333333333333333333333333333333333333","reverts":True,"says":"mint is refused to an account without the admin role"},
 {"id":"init-open","call":A,"fn":"initialize(string,string,address,address)()","args":["x","x","0x3333333333333333333333333333333333333333","0x3333333333333333333333333333333333333333"],"from":"0x3333333333333333333333333333333333333333","is":None,"says":"initialize can still be called at the block by any account"},
 {"id":"name","call":A,"fn":"name()(string)","is":"","says":"the collection has no name: it was never set up"},
 {"id":"eth","call":"0xca11bde05977b3631167028862be2a173976ca11","fn":"getEthBalance(address)(uint256)","args":[A],"is":0,"says":"the token holds no ETH"},
 {"id":"eip","ref":"https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md","says":"the change keeps a recovery for an EIP-7702 delegation and drops it for real code"},
]
d={
 "verdict":"finding","pattern":"PQ-19","issue":"signed-shortcut-lost","severity":"INFORMATIONAL","impact":"liveness","evidence_level":"source",
 "title":"Uninitialized ERC-1155 token drops relayed calls for accounts with real code",
 "justification":{"text":"A user loses only the relayed path, by moving its account to real code; direct calls still work.","checks":["ecdsa","direct-src","direct-approve"]},
 "whose":None,"action":None,
 "what":[
  {"text":"This ERC-1155 token lets a user act through a relayed call signed with ECDSA, and never asks the account itself.","checks":["ecdsa","relay","override","exec-ok","exec-code"]},
  {"text":"It was never set up: no account holds a role, so nothing can be minted until someone calls initialize.","checks":["init-slot","init-src","admin-count","depositor-count","mint-revert","init-open"]},
  {"text":"An account with real code loses the relayed path; direct calls still work.","checks":["ecdsa","direct-approve","eip"]}
 ],
 "evidence":[
  {"text":f"[executeMetaTransaction]({L}) recovers the signer with ECDSA, requires the user named in the call, then runs it as that user.","checks":["ecdsa","relay","msgsender","exec-ok","exec-wrong"]},
  {"text":f"[setApprovalForAll]({L}) and safeTransferFrom act on the caller with no signature; an account with code calls them directly.","checks":["direct-src","transfer-src","direct-approve","mc-code"]},
  {"text":f"[initialize]({L}) never ran here: no account holds a role, mint is refused, and anyone can still call it.","checks":["init-slot","admin-count","depositor-count","mint-revert","init-open"]}
 ],
 "mechanism":"executeMetaTransaction (NativeMetaTransaction.sol lines 25-52) builds the MetaTransaction struct with the user's nonce, and verify (lines 70-79) requires the user to be nonzero and to equal ecrecover of the EIP-712 hash; it then calls the token itself with the user's address appended (line 47), and ContextMixin.msgSender (lines 4-15), which ChildMintableERC1155 uses as _msgSender (line 142), takes that appended address. Transfers, approvals, burns and role checks all use _msgSender, so the same acts are open by a direct call. No ERC-1271 path exists. At the block the initializer flag (slot 0) is unset, the domain separator and name are empty, and neither the admin nor the depositor role has a member, so mint, mintBatch and deposit are refused and no token can exist; grantRole needs an admin, so only initialize, which any account can still call, would set the token up. The recovery calls the ecrecover builtin with all gas. Under EIP-8151 a user whose account has real code no longer recovers and loses the relayed path; an EIP-7702 delegation still recovers.",
 "ruled_out":[
  "An ERC-1271 path: the relayed call is accepted with ERC-1271-answering code at the signer (exec-code), so the account is never asked.",
  "A fixed gas amount: verify calls the ecrecover builtin, which forwards all gas (NativeMetaTransaction.sol line 78).",
  "A signature another party relies on later: the signature is checked in the call that uses it and nothing keeps it.",
  "A closed path: initialize is unset and open to any account (init-open), so the token can still be set up here.",
  "Proxies or copies: the study's scan lists no proxy, clone or other address running this code (a lead, not re-run here)."
 ],
 "questions":[],
 "checks":checks
}
json.dump(d,open("draft.json","w"),indent=1)
print(sum(len(w["text"]) for w in d["what"])+2, [len(e["text"]) for e in d["evidence"]], len(d["title"]), len(d["justification"]["text"]))
