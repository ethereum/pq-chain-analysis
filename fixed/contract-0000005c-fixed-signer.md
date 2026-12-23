---
id: contract-0000005c-fixed-signer
format: 2
title: Swap whitelists stop changing once all but one fixed signer take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only as listed signers move to real code; changes stop once fewer than two can sign, and none
  can be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0000005c9426e6910f22f0c00ed3690a4884dd6e#code
  copies: 6
  family: eb04fedbe0a3cf33de991960f14b5617
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new contract with new signer keys before all but one listed signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel-pools
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 6323879fc614
  says: the signed pool-whitelist function 0x23879fc6 is in the dispatcher
  for:
  - what
- id: sel-tokens
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 63839f7e6614
  says: the signed token-whitelist function 0x839f7e66 is in the dispatcher
  for:
  - what
- id: rec1
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 60019260f6
  says: both signed paths call the ecrecover precompile (address 1) on the first signature
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: '6000600183888888'
  says: a second signature is recovered over the same digest
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 8073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415614949
  says: the two recovered addresses must differ
  for:
  - evidence-1
  - justification
  - what
- id: signer-map
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 60009081526020819052604090205460ff16
  says: each recovered address is looked up in the boolean mapping at storage slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce-pools
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: '600480546002019055'
  says: the pool path adds 2 to the nonce at slot 4
  for:
  - notes
- id: nonce-tokens
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: '600380546002019055'
  says: the token path adds 2 to the nonce at slot 3
  for:
  - notes
- id: toggle-pools
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: '6002600089838151'
  says: the pool path writes each listed address into the mapping at slot 2
  for:
  - action
  - justification
  - what
- id: toggle-tokens
  bytecode: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  has: 6000600160008a8481518110
  says: the token path writes each listed address into the mapping at slot 1
  for:
  - action
  - justification
  - what
- id: weth-listed
  call: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  fn: whitelistedTokens(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 'true'
  says: 'the token whitelist is in use: WETH is listed'
  for:
  - what
- id: signer-a
  storage: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  slot: '0xa5c006c8c0a1ad7357ad56d5504b38e417fd66787f2d1fe0a4ab53d3e035222e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0000160ce56b16f258803cb1c2a3c8ce3af046e7 is marked in the slot-0 signer list
  for:
  - action
  - justification
  - what
- id: signer-b
  storage: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  slot: '0x0dada2f09a55a4e4407c8a471ff145d03939fbd2fc508e5ae197dc6709b72c56'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0000235f60518b324e36e2bc3806a7c521083c65 is marked in the slot-0 signer list
  for:
  - action
  - justification
  - what
- id: signer-a-eoa
  code: '0x0000160ce56b16f258803cb1c2a3c8ce3af046e7'
  is: empty
  says: the first known signer has no code
  for:
  - what
- id: signer-b-eoa
  code: '0x0000235f60518b324e36e2bc3806a7c521083c65'
  is: empty
  says: the second known signer has no code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: signer-c
  storage: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  slot: '0x2d4d8135c07f5675dfcd249326f130b3c735ab5b5ce47a9b3135a2b9d94be516'
  is: 1
  says: the deployer 0x874aca54... is marked in the slot-0 signer list
  for:
  - action
  - justification
  - what
- id: signer-d
  storage: '0x0000005c9426e6910f22f0c00ed3690a4884dd6e'
  slot: '0xd5c3fcba651996a490f75720fefd9fa18349e0cc3f7eefdcdce4ee25ef31c4bb'
  is: 1
  says: 0x000083fe... is marked in the slot-0 signer list
  for:
  - action
  - justification
  - what
- id: signer-c-eoa
  code: '0x874aca547d865acfaf1d195bf773e9cc39be45ab'
  is: empty
  says: the deployer has no code
  for:
  - what
- id: signer-d-eoa
  code: '0x000083fed471a799250a2e4d9fc3955d50d229a9'
  is: empty
  says: 0x000083fe... has no code
  for:
  - what
- id: deploy
  tx: '0x9463b50381eb2ea89ef273e5e28e95ef20f4c637d4fff9fae80c66148e1069db'
  ok: true
  says: the creation transaction, whose constructor marks the signers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract whose token and pool whitelist changes need ECDSA signatures from two
    distinct keys in its slot-0 signer list, which no function rewrites. PQ-17 notice, INFORMATIONAL from MEDIUM.
    Reader correction answering the refuter''s open point: the creation transaction''s constructor marks the deployer
    0x874aca54, 0x000083fe, 0x0000160c, 0x0000235f and one more key; the four known keys are listed and have no
    code (checks added), so changes stop only once fewer than two can sign; title, what, justification and action
    rewritten. Still a candidate: whether anyone uses it is open.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist changes need two distinct keys from the slot-0 list; four listed keys checked with no code; no code path rewrites the list"
  claims: "4e1e8d26cc951a982c3f2674611ef3582e95fc1b2042fca7d402e9050bed4875"
related: []
---

## What happens

This unverified swap contract changes its token and pool whitelists only when two different keys from a list set at deployment sign with ECDSA. At least four listed keys are plain accounts, and any two can sign; a key that takes real code stops counting, a delegation keeps working. It holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0000005c9426e6910f22f0c00ed3690a4884dd6e#code) recovers two signatures over one digest and requires two different signers, each marked in a stored list.

## Reviewer notes

### Mechanism

Unverified runtime code, read from the disassembly. Selectors 0x23879fc6 (entry 0x050c, to 0x13fa) and 0x839f7e66 (entry 0x0a0b, to 0x2382) take a list of addresses and two (v, r, s) signatures and check no caller. 0x3d17 and 0x427a build an EIP-191 digest (0x19 0x01, this address, a hash of a nonce and the list; slot 4 and slot 3) and call the ecrecover precompile at address 1 with all remaining gas; the shared tail at 0x3e18 recovers the second signature and calls 0x48ae, which reverts '4' if the two recovered addresses are equal and '5'/'6' unless each is marked in the mapping at storage slot 0. The callers then add 2 to the nonce and toggle every listed address in the mapping at slot 2 (pools, 0x23879fc6) or slot 1 (tokens, 0x839f7e66; whitelistedTokens reads slot 1). The swap functions revert with POOL_NOT_WHITELISTED or OUTPUT_TOKEN_NOT_WHITELISTED for unlisted pools and tokens. The runtime has six SSTOREs (0x1412, 0x14d1, 0x1541, 0x239a, 0x2459, 0x24c8): slots 4 and 3 (nonces) and the slot 2 and slot 1 mappings. None writes the slot-0 mapping, so the signer list was set at deployment and cannot change. 0x0000160c...46e7 and 0x0000235f...3c65 are marked in it and have no code. No LOG opcode in the runtime.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the recovered addresses are only compared with the slot-0 mapping (0x48ae-0x4a70).
- Ruled out: a direct path: neither signed selector checks the caller, and no other function writes the whitelists; the only CALLER uses are the WETH receive check and the swap senders.
- Ruled out: a fixed gas amount for the recovery: all three precompile calls pass GAS (DUP6 GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade: the tool found no DELEGATECALL and no upgrade selector.
- Ruled out: locked funds: the contract holds no ETH and no priced tokens; drainETH and drain send to the fixed address 0x0000f079e68bbcc79ab9600ace786b0a4db1c83c, which is not a signer (slot-0 entry zero).
- Ruled out: the same two signer keys also sign for 0x00000063f648c943346d2a239f0969bad32ff184 (card contract-00000063-fixed-signer).

### Questions

- Is this contract still used, and who runs it? No activity count was read for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
