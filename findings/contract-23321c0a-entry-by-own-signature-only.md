---
id: contract-23321c0a-entry-by-own-signature-only
format: 2
title: SWEEP fund investors whose accounts take real code can no longer get shares
status: confirmed
severity: INFORMATIONAL
justification: 'Getting shares needs the investor''s own ECDSA signature; it breaks only if the investor moves its account to real code.'
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82#code
  proxy_of: "0x1c68762d3b1263f9baabe8abc885cc08022c050a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x859250c8168e254928299d8014761b45eb2469e9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Get any shares you want through this contract before moving your account to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001c68762d3b1263f9baabe8abc885cc08022c050a'
  says: "the proxy's EIP-1967 slot names the implementation 0x1c68762d"
  for: [what]
- id: recover-helper
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f5f5f5f61394b8787876144f9565b92509250925061395b8282614540565b50909594505050505056'
  says: "the helper at pc 0x393c recovers a signer from a hash and a signature, then raises the recovery error"
  for: [what, evidence-1]
- id: recover-65
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f8080604184900361452d578435602086013560408701355f1a61451f89828585614715565b9550955095505050'
  says: "it accepts only a 65-byte signature and splits it into r, s and v"
  for: [what]
- id: ecrecover
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '6fa2a8918ca85bafe22016d0b997e4df60600160ff1b0384111561474457505f915060039050826147c9565b604080515f808252602082018084528a905260ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa15'
  says: "the recovery is the ecrecover precompile (address 1), s bound checked, all gas forwarded"
  for: [what, evidence-1]
- id: f1-compare
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '61393c565b90505f612ba8611d9a565b9050806001600160a01b0316826001600160a01b031614'
  says: "in the function behind 0x83cf57f7 the recovered address is compared with the sender helper at pc 0x1d9a"
  for: [what, evidence-1, justification, action]
- id: f1-order
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f5f5f611524888888612a06565b9250925092506001846004015f8581526020019081526020015f205f6101000a81548160ff0219169083151502179055506001846005015f8a60c0013581526020019081526020015f205f6101000a81548160ff021916908315150217905550876040013594506115a78860200160208101906115a19190614a81565b86612bfb56'
  says: "that function runs the signature check before it reaches the helper that mints at pc 0x2bfb"
  for: [what]
- id: b-compare
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5f6139d6611d9a565b6001600160a01b0381165f90815260078401602090815260408083208a35845290915290205490915060ff1615613a2557604051633a42b7b560e21b8152610b1d908290883590600401615ab0565b5f613a3961038d6040890160208a0161496d565b9050613a44816120d4565b9350816001600160a01b0316613a5b85888861393c565b6001600160a01b031614'
  says: "in the routine at pc 0x3966 the sender helper's address is the one the recovered address is compared with"
  for: [what, evidence-1, justification]
- id: b-order
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5f612da9828a8a6127b8565b9050806060015192505f612dbe888888613966565b9050612de56364dce0df60e11b611511855f6001600160a01b038f168e88606001516128a0565b612def8385612bfb56'
  says: "the routine behind 0xbb37f0ff and 0xc9b9c1be runs that signature routine (pc 0x3966) before it reaches the mint helper at pc 0x2bfb"
  for: [what]
- id: f2-entry
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b61195e87878787876119593689900389018961560a565b612d8156'
  says: "0xbb37f0ff enters the routine at pc 0x2d81"
  for: [what]
- id: f3-entry
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '61195e878787878786612d8156'
  says: "0xc9b9c1be enters the same routine"
  for: [what]
- id: sel-83cf57f7
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '806383cf57f71461076657'
  says: "0x83cf57f7 is dispatched to pc 0x0766"
  for: [what]
- id: sel-bb37f0ff
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '8063bb37f0ff1461092157'
  says: "0xbb37f0ff is dispatched to pc 0x0921"
  for: [what]
- id: sel-c9b9c1be
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '8063c9b9c1be146109a657'
  says: "0xc9b9c1be is dispatched to pc 0x09a6"
  for: [what]
- id: sender
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f366014808210801590611db25750611db2336112bb565b15611dd857611dc536828403815f615734565b611dce9161575b565b60601c9250505090565b33925050509056'
  says: "the sender is the caller, or the last 20 bytes of the call data when the caller is the trusted forwarder"
  for: [what, evidence-1, justification, notes]
- id: is-forwarder
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f6112c4611426565b6001600160a01b0316826001600160a01b031614905091905056'
  says: "a caller is the trusted forwarder when it equals the stored forwarder address"
  for: [notes]
- id: forwarder-read
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f61142f61208c565b600201546001600160a01b031691905056'
  says: "that address is read from the third word of a stored namespace"
  for: [notes]
- id: forwarder
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0x8ed5a5e59605bf1bb70250c28e3ccfc276cf144ad9d92cb22970e31e373a3602'
  is: '0x000000000000000000000000d246e0f865c2bc99ee906008c4c68c549435a2e1'
  says: "the stored trusted forwarder is 0xd246e0f8"
  for: [notes]
- id: no-1271
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '1626ba7e'
  absent: true
  says: "no ERC-1271 selector appears"
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '630b135d3f60e11b'
  absent: true
  says: "nor is that selector built by a shift"
  for: [what]
- id: eip191
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '19457468657265756d205369676e6564204d6573736167653a0a'
  says: "the signed hash is in the Ethereum Signed Message form"
  for: [notes]
- id: mint-call
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '63826513b560e01b'
  says: "the code builds a call to flowMint(address,uint256) (selector 0x826513b5)"
  for: [what, evidence-2]
- id: token-slot
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0xb257b0233c7ff06e7679ab2940b8501a8d31c35934b92a5ed1a1c9ba9f805b00'
  is: '0x000000000000000000000000cc48cf0381b626644ed773e3c2b79ff68deec2bf'
  says: "the contract's first stored address is the fund token 0xcc48cf03"
  for: [what, evidence-2]
- id: token-name
  call: '0xcc48cf0381b626644ed773e3c2b79ff68deec2bf'
  fn: name()(string)
  is: State Street Galaxy Onchain Liquidity Sweep Fund
  says: "that token is the State Street Galaxy Onchain Liquidity Sweep Fund"
  for: [what, evidence-2]
- id: token-symbol
  call: '0xcc48cf0381b626644ed773e3c2b79ff68deec2bf'
  fn: symbol()(string)
  is: SWEEP
  says: that token's symbol is SWEEP
  for: [what, evidence-2]
- id: rep-len
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0xb257b0233c7ff06e7679ab2940b8501a8d31c35934b92a5ed1a1c9ba9f805b08'
  is: '0x0000000000000000000000000000000000000000000000000000000000000079'
  says: "a stored text of 60 bytes sits in the eighth stored word"
  for: [notes]
- id: rep-1
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0x6a65fd23d9ad25c545b426dd3e1065ebf4037e8a06567d95a1e91f3530c63852'
  is: '0x68747470733a2f2f746f6b656e697a6174696f6e2e67616c6178792e636f6d2f'
  says: "the text starts https://tokenization.galaxy.com/"
  for: [notes]
- id: rep-2
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0x6a65fd23d9ad25c545b426dd3e1065ebf4037e8a06567d95a1e91f3530c63853'
  is: '0x232f696e766573746f72726570726573656e746174696f6e732f763100000000'
  says: "and ends #/investorrepresentations/v1"
  for: [notes]
- id: upgrade-fn
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '634f1ef286'
  says: "the implementation carries upgradeToAndCall"
  for: [notes]
- id: uups-id
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '6352d1902d'
  says: "and proxiableUUID"
  for: [notes]
- id: stored-address
  storage: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  slot: '0x8ed5a5e59605bf1bb70250c28e3ccfc276cf144ad9d92cb22970e31e373a3601'
  is: '0x000000000000000000000003a07262f1923738308a2b7f476716a93b7be2c2f2'
  says: "the second word of that stored namespace holds the address 0xa07262f1 and a state value of 3"
  for: [notes]
- id: mint-target
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b5f612c046120b0565b805460405163826513b560e01b81529192506001600160a01b03169063826513b590612c369086908690600401615ab056'
  says: "the mint helper at pc 0x2bfb builds flowMint(address,uint256) and calls it on the address in the contract's first stored word"
  for: [what, evidence-2, notes]
- id: upgrade-refused
  call: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  data: '0x4f1ef2860000000000000000000000001c68762d3b1263f9baabe8abc885cc08022c050a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1a1b8bf1'
  says: "an arbitrary caller's upgradeToAndCall is refused with RoleNotHeld(caller, zero role), error 0x1a1b8bf1"
  for: [notes]
- id: text-hop
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b610ce456'
  says: "the decoded evidence time is passed on to the text builder at pc 0x0ce4"
  for: [notes]
- id: text-lib-call
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b6060736f068c4c2b3879ff7a5d8a820748b8fb2370b5d363d6602999610d086120b0565b600801846040518363ffffffff1660e01b8152600401610d299291906151fd565b5f60405180830381865af4158015610d43573d5f5f3e3d5ffd5b505050506040513d5f823e601f3d908101601f19168201604052610d6a919081019061529256'
  says: "that builder delegatecalls the library 0x6f068c4c (selector 0xd6602999) with the stored text and the time"
  for: [notes]
- id: text-lib-join
  bytecode: '0x6f068c4c2b3879ff7a5d8a820748b8fb2370b5d3'
  has: '6a52a34b6b2b9ba30b6b81d160a51b'
  says: "the library adds a line \"Timestamp: \" after the text"
  for: [notes]
- id: text-lib-utc
  bytecode: '0x6f068c4c2b3879ff7a5d8a820748b8fb2370b5d3'
  has: '303030302d30302d30302030303a30303a303020555443'
  says: "and writes the time in UTC as YYYY-MM-DD HH:MM:SS"
  for: [notes]
- id: f1-time
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '5b612aa9612a816080890160608a0161496d565b612a9160a08a0160808b0161496d565b600a840154640100000000900463ffffffff166138aa56'
  says: "in the function behind 0x83cf57f7 the evidence word at offset 0x60 goes to the time checks"
  for: [notes]
- id: f1-text
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '612b8461038d6080890160608a0161496d565b9150612b8f826120d4565b92505f612b9d84888861393c56'
  says: "and the same word goes to the text builder, then the hash, then the recovery"
  for: [notes]
- id: b-time
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '6139a5613985604087016020880161496d565b613995606088016040890161496d565b600a84015463ffffffff166138aa56'
  says: "in the routine at pc 0x3966 the evidence word at offset 0x20 goes to the time checks"
  for: [notes]
- id: b-text
  bytecode: '0x1c68762d3b1263f9baabe8abc885cc08022c050a'
  has: '613a3961038d6040890160208a0161496d565b9050613a44816120d456'
  says: "and the same word goes to the text builder and the hash"
  for: [notes]
- id: upgrade-by-owner
  call: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  data: '0x4f1ef2860000000000000000000000001c68762d3b1263f9baabe8abc885cc08022c050a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x859250c8168e254928299d8014761b45eb2469e9'
  is: '0x'
  says: "a call to upgradeToAndCall from 0x859250c8 is accepted (it does not revert), so that account can upgrade this proxy"
  for: [admin, notes]
- id: upgrade-policy
  call: '0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82'
  data: '0x8217abd14f1ef286000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000af3d2bbad96309839a407be8f034fd3d7f1045db'
  says: "the contract's first policy for upgradeToAndCall (0x4f1ef286) is the contract 0xaf3d2bba"
  for: [notes]
- id: policy-owner
  call: '0xaf3d2bbad96309839a407be8f034fd3d7f1045db'
  fn: owner()(address)
  is: '0x859250c8168e254928299d8014761b45eb2469e9'
  says: "that policy's owner is 0x859250c8, an account with no code"
  for: [admin, notes]
- id: owner-eoa
  code: '0x859250c8168e254928299d8014761b45eb2469e9'
  is: empty
  says: that account has no code
  for: [admin, notes]
- id: owner-nonce
  nonce: '0x859250c8168e254928299d8014761b45eb2469e9'
  min: 1
  says: it has sent transactions, so its key is presumed live
  for: [notes]
- id: live-use
  tx: "0x46be41718fc4d3ea51a71a0a249bf2f4caf01cfbce107c14e8c7e3f2a113a615"
  ok: true
  says: "a transaction that XATU's traces show calling 0xbb37f0ff (a signed share entry) on this proxy succeeded at block 26,536,105"
  for: [notes]
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover helper compared with the sender, no 1271 selectors; mint helper reached only after the check (jumps 0x15a3, 0x2deb); path live (signed entry used at 26,536,105)"
  claims: "5b46259c48a1805992cd3abd998225d997bb4c27a68da411d72f96ffd3871f44"
- who: "parithosh:01a257b2-5f1e, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover helper compared with the sender, no 1271 selectors; mint helper reached only after the check; path live (signed entry used at 26,536,105)"
  claims: "6c6c4377d126d245d3e023333584eb99690b325ea13ee251b0eb6d299a1f1f9c"
related: []
---

## What happens

This contract mints shares of a tokenised fund for investors. The functions that do so first recover an ECDSA signature and require it to come from the sender; there is no ERC-1271 path. An account with real code can no longer get shares through them.

## Evidence

- The implementation's code [recovers a signer with ecrecover](https://etherscan.io/address/0x1c68762d3b1263f9baabe8abc885cc08022c050a#code) and requires it to equal the sender, with no ERC-1271 call.
- The shares are those of the [SWEEP fund token](https://etherscan.io/address/0xcc48cf0381b626644ed773e3c2b79ff68deec2bf), which the contract mints through a flowMint call.

## Reviewer notes

### Mechanism

The helper at pc 0x393c is an OpenZeppelin-style ECDSA.recover(hash, signature): 65-byte signatures only, s bound checked, the ecrecover precompile with all gas. No code-size test and no ERC-1271 call come first (neither selector appears). Two places call it: the function behind 0x83cf57f7 (pc 0x2b99) and the routine at pc 0x3966 that the common path of 0xbb37f0ff and 0xc9b9c1be runs (pc 0x3a57). Both compare the recovered address with the sender helper at pc 0x1d9a: the caller, or, when the caller is the stored trusted forwarder 0xd246e0f8, the last 20 bytes of the call data. No stored owner, policy author or session key enters that comparison. The hash is in the Ethereum Signed Message form, over the stored 60-byte link to the investor representations, a line "Timestamp: " and the evidence's issue time in UTC (library 0x6f068c4c); the same word feeds the time checks. After the check the code reaches the mint helper at pc 0x2bfb, which calls flowMint(address,uint256) on the fund token, the contract's first stored address. The implementation carries upgradeToAndCall; an arbitrary caller's attempt is refused with RoleNotHeld(caller, zero role), but the call is accepted from 0x859250c8, an account with no code that owns the first policy attached to upgradeToAndCall (0xaf3d2bba).

### Checks

- eth_getCode at block 26,590,000: 109 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1c68762d3b1263f9baabe8abc885cc08022c050a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x23321c0ad8c3b0a56ce2908bb99ce87242e06d82: verified, name UtilityCheckerProxy
- Sourcify/Blockscout for 0x1c68762d3b1263f9baabe8abc885cc08022c050a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a fixed gas for the recovery: the call forwards all gas.
- Path state: live: 0xbb37f0ff was called here 8 times in XATU's traces, last at block 26,536,105 (`live-use`).
- Not read: the contract at 0xa07262f1.
- Second reading (cast disassemble, not a check): three CALLs (pcs 0x2c50, 0x3b79, 0x4805), no CREATE or SELFDESTRUCT; the mint helper 0x2bfb is jumped to only at 0x15a3 and 0x2deb, after the check; the three libraries have no CALL, DELEGATECALL, CREATE or SELFDESTRUCT. No mint path skips the signature.
- Not read: other upgrade-role holders; the rating does not depend on them.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judged from the implementation's bytecode (task 561, row 431).
- 2026-12-11: confirmed by parithosh:01a257b2-5f1e: opcode counts re-read; path live.
