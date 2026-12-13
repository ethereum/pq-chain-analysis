---
id: contract-59c10dff-fixed-gas-recovery
format: 2
title: A gas-fixed proof recovery sits in a function Provable's delivery never calls
status: confirmed
severity: CRITICAL
justification: No update path; the recovery is CRITICAL even though Provable's own delivery never reached it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  code: decompiled
  code_url: code/0x7d5f737a2a91d304ab6d906d081038def9a09f49d2c00b1f5b6543adb75e2b60.sol
  copies: 4
  family: 7d0cf8b424b5530cda63b8e35a2250b6
  upgradeable: 'no'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Nobody can upgrade this contract; the deployer can only redeploy. Its ETH leaves only as Provable query
  fees when getRandomNumber is called.
evidence_level: bytecode
checks:
- id: gas-site
  bytecode: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  has: 60006001610bb8f1
  says: a CALL with value 0 to address 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  data: '0x38bbfa500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'Provable''s proof callback succeeds from any caller with a junk proof: an empty stub that checks nothing'
  for:
  - what
- id: e7-sender
  call: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  data: '0xe7bfd4310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  reverts: true
  says: the function holding the recovery, 0xe7bfd431, reverts even for Provable's historical sender
  for:
  - what
- id: rn-zero
  call: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  fn: randomNumber()(uint256)
  is: 0
  says: no random number has ever been stored
  for:
  - what
- id: disp-e7
  bytecode: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  has: 63e7bfd431
  says: 0xe7bfd431 is a dispatcher entry, the function reaching the 3,000-gas recovery
  for:
  - evidence-1
  - what
- id: disp-rn
  bytecode: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  has: 63dbdff2c1
  says: getRandomNumber() is a dispatcher entry
  for:
  - notes
- id: no-proxy
  storage: '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59c10dff7cf241836a341898d3bf8f3130985fbe'
  is: '20000000000000000'
  says: 0.02 ETH held at the block
  for:
  - notes
  - whose
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - notes
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not registered at the block
  for:
  - notes
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - notes
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB44b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified randomness contract: the fixed 3,000-gas recovery sits only in 0xe7bfd431, callable
    only by the registered callback sender; no number was ever delivered; no upgrade path; Provable dormant. Its
    ETH leaves only as Provable query fees through getRandomNumber (the PR #85 verifier traced 0.00406 ETH to the
    connector). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The reader restored the action after
    the verifier''s trace.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x301f: CALL(3000, 0x01), the only recovery; no SELFDESTRUCT or DELEGATECALL; node checks hold (randomNumber 0)"
  claims: "5a9dacbeefb271dd972588a5f216d1d5fa5125dce232cd38c56a0340c09c3de7"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: 0.02 ETH held at the block, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "b6be549ebe79221c190afe904e6e1cd61a5a4ec4e39ed0958356e2099e22de74"
related: []
---

## What happens

Provable's callback (0x38bbfa50) is an empty stub here; randomNumber is 0, so it never delivered a number. The 3,000-gas recovery sits only in 0xe7bfd431, reachable only by Provable's registered sender, which is nobody today, though its admin could still register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x59c10dff7cf241836a341898d3bf8f3130985fbe#code) calls precompile 0x01 with a constant 3,000 gas inside selector 0xe7bfd431, not Provable's callback.

## Reviewer notes

### Mechanism

Unverified. Five dispatcher entries: 0x27dc297e and 0x38bbfa50 (Provable's __callback with/without proof) are here empty stubs that succeed from any caller and do nothing; randomNumber() reads 0 at the block, so Provable has never delivered through them. 0xdbdff2c1 is getRandomNumber(), payable, permissionless, and only forwards ETH to Provable as a query fee. 0xe7bfd431 is a separate function that requires msg.sender == the Provable connector's cbAddress(), then runs an ECDSA recovery over the delivered proof with a CALL to precompile 0x01 and a literal 3,000 gas (offset 0x2ff3, confirmed reached by a stack walk from this selector). Provable's two known historical senders are not registered in the connector today, so nothing can call 0xe7bfd431 successfully right now; its delivery always used the stub instead. The connector's admin (an EOA) can still call addCbAddress to register a sender that could call 0xe7bfd431, and once registered that call would recover with 6,100+ gas needed post-EIP-8151 against a fixed 3,000, failing for good. No withdrawal, selfdestruct or owner selector exists in this contract: the ETH can leave only as a Provable query fee spent by getRandomNumber, which anyone may call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an update path for the gas: the gas operand is a literal in the runtime, and the EIP-1967 implementation slot is empty (not a proxy, not upgradeable); nobody can change it, only redeploy.
- Ruled out: Provable's normal delivery reaching the recovery: it calls the stub 0x38bbfa50, not 0xe7bfd431; randomNumber is 0, so no proof was ever actually verified.
- Ruled out: the path is closed for good: the connector's live admin can register a callback sender able to call 0xe7bfd431.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-12: value.whose set to operator and backed by the call of the query-fee balance, with no owner or withdraw (task #2225).
