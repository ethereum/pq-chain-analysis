---
id: dopplererc20v1-42c83c8e-signed-shortcut-lost
format: 2
title: DopplerERC20V1 holders who move to real code lose permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  name: DopplerERC20V1
  code: bytecode
  code_url: https://etherscan.io/address/0x42c83c8ec609d834152468faa78c3e400ab3a648#code
  copies: 8
  family: 18cc3e6375c5b923e30435e3f49bd5b4
  upgradeable: 'no'
  admin: '0xde3599a2ec440b296373a983c85c365da55d9dfa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  still work.
evidence_level: source
checks:
- id: code-a
  code: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of code, not empty
  for:
  - notes
- id: signer-code
  code: '0x3712eca75e00b59cb002e5c64d0ed59a6ae52214'
  is: empty
  says: the account that signs the live permit and delegation has no code at the block
  for:
  - what
- id: delegate
  bytecode: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  has: 73edf3f3981e98077591c1b909bccff0e572bd50f85af4
  says: its code pushes the implementation 0xedf3f398 and delegatecalls it, so that code runs here and its target
    cannot change
  for:
  - upgradeable
  - what
- id: impl-slot
  storage: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot is set here
  for:
  - upgradeable
- id: admin-slot
  storage: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: no EIP-1967 admin slot is set here
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: upgradeTo(address)
  absent: true
  says: the code that runs has no upgradeTo
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code that runs has no upgradeToAndCall
  for:
  - upgradeable
- id: name-src
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: src/tokens/DopplerERC20V1.sol
  line: 116
  has: contract DopplerERC20V1 is ERC20, Initializable, Ownable, ERC20Votes {
  says: the verified source of the code that runs names the contract DopplerERC20V1
  for:
  - name
  - what
- id: supply
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address, so it was initialized here
  for:
  - what
- id: owner
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: owner()(address)
  is: '0xDe3599a2eC440B296373a983C85C365DA55d9dFA'
  says: the token answers an owner through this address, so it was initialized here
  for:
  - what
- id: permit-fn
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - action
  - what
- id: permit-body
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3712ECa75e00b59cb002e5C64d0Ed59A6AE52214'
  - '0x0000000000000000000000000000000000000000'
  - 1
  - 1893456000
  - 28
  - '0x1b7052f80b2b02e1b05b8b321397fad358079652f2ab6659eadc4669b3ee52d1'
  - '0x695ef0320dac8866cecd6dcb7a776251342813da1c8a64f2e05e23bb46754c62'
  from: '0x3712ECa75e00b59cb002e5C64d0Ed59A6AE52214'
  is: 0x
  says: a permit signed by an account that has no code at the block is accepted through this address
  for:
  - what
- id: permit-wrong-owner
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000000'
  - 1
  - 1893456000
  - 28
  - '0x1b7052f80b2b02e1b05b8b321397fad358079652f2ab6659eadc4669b3ee52d1'
  - '0x695ef0320dac8866cecd6dcb7a776251342813da1c8a64f2e05e23bb46754c62'
  from: '0x3712ECa75e00b59cb002e5C64d0Ed59A6AE52214'
  reverts_with: '0xddafbaef'
  says: a permit whose signer is not the named holder is rejected
  for:
  - evidence-1
- id: bysig-fn
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has delegateBySig
  for:
  - action
  - what
- id: bysig-body
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 145
  has: function delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile and all the gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 198
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: bysig-live
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 1893456000
  - 27
  - '0x23232c875f8dad16ce4b60713b60c39ffaee7008ca8b0406a2aa61ff26ef39a3'
  - '0x728f2af4797b5c98c4cae66709b8927dd4775c771eeb7640de3f7a9b1dfdaba1'
  from: '0x3712ECa75e00b59cb002e5C64d0Ed59A6AE52214'
  is: 0x
  says: a delegation signed by an account that has no code at the block is accepted through this address
  for:
  - what
- id: bysig-nonce
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 1893456000
  - 27
  - '0x23232c875f8dad16ce4b60713b60c39ffaee7008ca8b0406a2aa61ff26ef39a3'
  - '0x728f2af4797b5c98c4cae66709b8927dd4775c771eeb7640de3f7a9b1dfdaba1'
  from: '0x3712ECa75e00b59cb002e5C64d0Ed59A6AE52214'
  reverts_with: '0x1838d95c'
  says: a delegation signature with the wrong nonce is rejected
  for:
  - evidence-2
- id: approve-fn
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve
  for:
  - action
- id: approve-body
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - evidence-3
  - what
- id: approve-live
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a direct approve call on this address succeeds without any signature
  for:
  - evidence-3
  - justification
  - what
- id: delegate-fn
  selector: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  fn: delegate(address)
  says: the code that runs has a direct delegate
  for:
  - action
- id: delegate-body
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 140
  has: function delegate(address delegatee)
  says: delegate is a direct call of the holder
  for:
  - evidence-3
  - what
- id: delegate-live
  call: '0x42c83c8ec609d834152468faa78c3e400ab3a648'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0x
  says: a direct delegate call on this address succeeds without any signature
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: guard-permit
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: guard-vote
  source: '0xedf3f3981e98077591c1b909bccff0e572bd50f8'
  file: lib/solady/src/tokens/ERC20Votes.sol
  lines:
  - 145
  - 199
  has: function delegateBySig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42c83c8e-3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The 44-byte constant-delegate clone runs DopplerERC20V1 (0xedf3f398): permit and delegateBySig
    recover with ecrecover and never ask the holder, with no ERC-1271 selector, while approve and delegate act for
    msg.sender directly and stay open. Both signed calls pass at the block with a plain account (0x3712, its own
    code check says empty), and the direct calls succeed. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19),
    confirmed from source; the name is stated with a check because the tool reads the unverified clone. The card
    was sent back twice (the live signer had a 7702 delegation, then its no-code says lacked a code check); a fresh
    refuter agreed on the final text. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 44-byte clone delegatecalls DopplerERC20V1, whose permit and delegateBySig recover with ecrecover and never ask the holder, while approve and delegate stay open; the plain signer has no code and both signed calls pass"
  claims: "d8101d70c18c935dfc7853355b5b4da7fe9c912acce3d0be99ec8581d8820f39"
related: []
---

## What happens

This token runs the verified DopplerERC20V1 code; both signed calls are live: a holder approves by permit or delegates by signed message, or calls approve or delegate directly. A holder whose account takes real code loses both signed ways and keeps the direct calls; EIP-7702 delegations still work.

## Evidence

- [permit](https://eth.blockscout.com/address/0xedf3f3981e98077591c1b909bccff0e572bd50f8?tab=contract) calls the ecrecover precompile and reverts unless the result is the holder named in the call; it never asks the holder's account.
- [delegateBySig](https://eth.blockscout.com/address/0xedf3f3981e98077591c1b909bccff0e572bd50f8?tab=contract) recovers the signer and delegates that signer's votes; it never asks the signer's account.
- [approve](https://eth.blockscout.com/address/0xedf3f3981e98077591c1b909bccff0e572bd50f8?tab=contract) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solady/src/tokens/ERC20.sol, line 389) builds its EIP-712 digest and calls the ecrecover precompile with all gas on line 448; line 454 reverts unless the returned address is the holder named in the call, then the allowance is set. delegateBySig (lib/solady/src/tokens/ERC20Votes.sol, line 145) recovers the signer on line 184, requires that signer's nonce to match on line 190 and delegates that signer's votes on line 198. approve (ERC20.sol, line 186) sets the caller's own allowance and delegate (ERC20Votes.sol, line 140) the caller's own votes. This address runs 44 bytes that push the implementation 0xedf3f3981e98077591c1b909bccff0e572bd50f8 and delegatecall it, so the state is read through this address and the source read is the implementation's. Nothing asks the holder's account: neither isValidSignature selector is present. Under EIP-8151 a recovery returns no address for an account with real code, so its signatures are refused here; an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and neither permit nor delegateBySig has such a branch.
- Ruled out: another signed function left out of this card: permit and delegateBySig are the only two calls to the ecrecover precompile in the whole verified source.
- Ruled out: a fixed gas amount in the code: both recoveries forward all gas, so nothing here fails for everyone at activation.
- Ruled out: an owner or controller function that does the same act without a signature: the owner can lock or unlock the pool and change the token URI, and the controller can disable the balance limit; none of them moves a holder's tokens or sets an allowance.
- Ruled out: a signature another party holds and relies on later: both signatures are checked in the call that uses them, so no party holds one and acts on it elsewhere.
- Ruled out: an unused or retired copy: this address answers as an initialized token with a supply and an owner set, and the header's activity shows a call in the 90 days before the block.
- Ruled out: the 7 other addresses that run this code: this card is this address's own state (its supply and owner); each copy's state is its own.
- Ruled out: a reader opening the address's own code page: it shows 44 unverified bytes, so every code link in the evidence is the implementation 0xedf3f3981e98077591c1b909bccff0e572bd50f8 that this address delegatecalls and whose verified source was read.
- Ruled out: both signed calls were run at block 26,438,999 with a valid signature from an account without code, and both were accepted; the direct approve and delegate calls succeeded there too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
