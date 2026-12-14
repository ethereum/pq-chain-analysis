---
id: contract-e08279f5-rotate-signer-before-migrating
format: 2
title: Buy-back operator must replace its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Its signature pays the buy-back to the caller; once its account takes real code, it can only pay
  the contract.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe08279f520087a77359e68909c7949191a1c80cc'
  code: bytecode
  code_url: https://etherscan.io/address/0xe08279f520087a77359e68909c7949191a1c80cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 104
impact: liveness
action: Replace the buy-back operator with setBuybackOperator before that account takes real code.
evidence_level: bytecode
checks:
- id: fn
  selector: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: executeBuyback(uint256,bytes)
  says: the code has executeBuyback(uint256,bytes), the function that checks a signature
  for:
  - evidence-1
- id: branch
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 30841561109b57
  says: at 0x0fab an empty signature (length 0) jumps past the check with the contract's own address
  for:
  - evidence-2
  - justification
  - what
- id: caller
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 5b50335b
  says: the signed branch ends at 0x1098-0x109b by replacing the contract address with the caller
  for:
  - evidence-2
  - justification
  - what
- id: payload
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 6001600160a01b038781166020830152
  says: 0x115e-0x116d write that address as the first word of the buyback payload
  for:
  - evidence-2
  - justification
  - what
- id: take-to
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: '8981166024830152'
  says: the take call at 0x29c6 writes its recipient argument from the payload's first word
  for:
  - evidence-2
  - what
- id: take-sel
  selector: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: take(address,address,uint256)
  says: the code calls the pool manager's take, which sends the bought tokens out
  for:
  - notes
- id: ec
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the recovery at 0x22f5 calls precompile 0x1 with GAS: no fixed amount'
  for:
  - what
- id: opread
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 6007546201000090046001600160a01b0316
  says: 0x0fb2-0x0fc3 read the operator from storage slot 7, shifted down 16 bits
  for:
  - evidence-1
  - justification
  - what
- id: opcmp
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 5b6001600160a01b03161461109857
  says: 0x1058-0x1066 compare the recovered address with the operator, jumping to 0x1098 on a match
  for:
  - evidence-1
  - justification
  - what
- id: opget
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: buybackOperator()(address)
  is: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  says: the operator stored at the block is 0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: owner()(address)
  is: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  says: the owner, the only account that may replace the operator, is the operator itself
  for:
  - action
- id: setter
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: setBuybackOperator(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setBuybackOperator refuses every caller but the owner
  for:
  - action
- id: setter-ok
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  data: '0x3cdc32f8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  is: 0x
  says: the owner's own call to setBuybackOperator goes through
  for:
  - action
- id: slot7
  storage: '0xe08279f520087a77359e68909c7949191a1c80cc'
  slot: 7
  is: '0x000000000000000000000b2558e32549b4dfc1fcce5e28b8aadcb369c4630101'
  says: slot 7 holds the operator above two low bytes, both set at the block
  for:
  - evidence-3
- id: enabled
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: buybackEnabled()(bool)
  is: true
  says: buy-back is enabled at the block
  for:
  - evidence-3
  - what
- id: empty
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: executeBuyback(uint256,bytes)
  args:
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x295dec06'
  says: an empty signature from any account passes the check and stops at NothingToBuyBack
  for:
  - evidence-2
  - what
- id: empty-op
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: executeBuyback(uint256,bytes)
  args:
  - 0
  - 0x
  from: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  reverts_with: '0x295dec06'
  says: the operator's own account also passes with an empty signature
  for:
  - notes
- id: signed
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: executeBuyback(uint256,bytes)
  args:
  - 0
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xaca9361e'
  says: a 65-byte signature from a non-operator is checked and reverts BadOperatorSignature
  for:
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe08279f520087a77359e68909c7949191a1c80cc'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: rope
  call: '0x25d220a30bc3927582ad5833170d7e9d73045687'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe08279f520087a77359e68909c7949191a1c80cc'
  is: 0
  says: the contract holds no ROPE at the block
  for:
  - evidence-3
  - what
- id: token
  call: '0xe08279f520087a77359e68909c7949191a1c80cc'
  fn: token()(address)
  is: '0x25d220a30bc3927582ad5833170d7e9d73045687'
  says: the token it buys back is 0x25d220a30bc3927582ad5833170d7e9d73045687 (ROPE)
  for:
  - what
- id: opcode
  code: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  is: empty
  says: the operator's account has no code, so it can take real code later
  for:
  - action
  - what
- id: nonce
  nonce: '0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463'
  min: 105
  says: 'the operator key is live: it has sent 105 transactions'
  for:
  - action
- id: fallback
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 3661034f5700
  says: 0x349-0x34e stop on a plain ETH transfer, so anyone can fund the buyback
  for:
  - notes
- id: no1271
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - notes
- id: no1271b
  bytecode: '0xe08279f520087a77359e68909c7949191a1c80cc'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e08279f5-2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: From the bytecode (unverified, candidate): the buyback needs a 65-byte signature recovering to
    the operator in slot 7 and then pays the caller, while an empty signature pays the contract, so the stored key
    decides who receives the bought tokens; setBuybackOperator rewrites it and only the owner (the same live EOA)
    can call it. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). The first author''s removal was refuted
    (the empty branch is not an equal substitute and the zero balance is not a closure since the fallback accepts
    ETH); I sent the row back with feedback and the new draft was accepted. Refuter agreed; no corrections. Checked
    with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: a 65-byte signature must recover to the slot-7 operator and then pays CALLER, while an empty signature pays the contract; setBuybackOperator rewrites that field and only the live owner can call it; no 1271"
  claims: "a455713218c62431dafbc73b2c0e365dcd17c3d5d80e87a8616dc48829f2c272"
related: []
---

## What happens

It buys its own token back with its ETH; buy-back is enabled, the operator is set, and it holds no ETH or ROPE. The operator's signature pays the caller; an empty signature pays the contract. Once its account takes real code its signatures stop recovering; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xe08279f520087a77359e68909c7949191a1c80cc#code) recovers the buy-back signer with ECDSA and compares it with the operator in slot 7 (0x0fb2-0x1066).
- The [code](https://etherscan.io/address/0xe08279f520087a77359e68909c7949191a1c80cc#code) skips the check for an empty signature, so the buy-back pays the contract and not the caller (0x0fab-0x109b).
- At the block the operator is [0x0b25...c463](https://etherscan.io/address/0x0b2558e32549b4dfc1fcce5e28b8aadcb369c463), buy-back is enabled, and the contract holds no ETH or ROPE.

## Reviewer notes

### Mechanism

executeBuyback(uint256,bytes) (0x3aed1ccd) is dispatched at 0x052e to 0x0f68. There slot 7's low byte must be 1, or BuybackDisabled (0xc342047e) reverts. At 0x0fab the code pushes ADDRESS, duplicates the signature length and jumps to 0x109b when it is zero. Otherwise 0x0fb2-0x0fc3 read the operator as slot 7 >> 16 & 2^160-1; 0x0fca-0x104f hash address(this), chainid and msg.sender under the EIP-191 prefix; 0x22f5-0x230b call precompile 0x1 with GAS; 0x1058-0x1066 compare the result with the operator and revert BadOperatorSignature (0xaca9361e). Success ends at 0x1098-0x109a (POP CALLER). Both branches join at 0x109b with one address, stored at 0x115e-0x116d as the first word of the unlock payload; 0x11b7-0x11f8 call unlock (0x48c89491) on the Uniswap v4 PoolManager 0x000000000004444c5dc75cb358380d2e3de08a90. The callback at 0x1895 decodes the payload, 0x25a1 swaps and 0x2989-0x29d4 call take (0x0b0d9c09) with the ROPE token 0x25d220a30bc3927582ad5833170d7e9d73045687 and that address as the recipient. setBuybackOperator(address) (0x3cdc32f8, body 0x145e) passes the owner check at 0x207f and writes slot 7 bits 16-175, rejecting zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the staticcall at 0x22f5 forwards GAS, no constant is given.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the recovered address is compared with the stored operator directly.
- Ruled out: the empty signature doing the same thing: it leaves the contract itself as the recipient, not the caller (0x0fab-0x109b against 0x1098-0x109a). A simulation with a test key in slot 7 and a stand-in pool manager put the caller in the unlock payload and the caller in the take call when signed, and the contract in both when the signature was empty.
- Ruled out: the path being closed at the block: buy-back is enabled; the zero ETH balance is not a closure, since the fallback at 0x349 accepts a plain ETH transfer, so anyone can fund it.
- Ruled out: the operator being dead: its account has no code and nonce 105, so the key is live.
- Ruled out: the owner being another account: owner() is the operator itself; setBuybackOperator succeeds from it and reverts OwnableUnauthorizedAccount (0x118cdaa7) from another account.
- Ruled out: a proxy: the tool reads no proxy, the owner is an account with no code, and the disassembly has no DELEGATECALL.
- Ruled out: a second signature check on the path: the three staticcalls go to precompile 0x1, the position manager's ownerOf and a token balanceOf.
- Ruled out: a rated issue beside this notice: no fixed gas amount and no replay of this address in the dossier, so no other finding is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
