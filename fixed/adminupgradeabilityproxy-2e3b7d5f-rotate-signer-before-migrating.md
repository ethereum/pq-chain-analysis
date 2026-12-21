---
id: adminupgradeabilityproxy-2e3b7d5f-rotate-signer-before-migrating
format: 2
title: Exchange's operator key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the key holder moves that account to code, and it can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  name: AdminUpgradeabilityProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562#code
  proxy_of: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  copies: 3
  family: 6e95e6c8253e5118e19f742b116bcdf1
  upgradeable: 'yes'
  admin: '0xf745e813b24a3442f1e20c748412de5dcea6c5f0'
value:
  usd: 92
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the operator key before moving its account to real code; the holder's direct call can still replace
  the key.
evidence_level: bytecode
checks:
- id: implslot
  storage: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000ceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  says: the proxy's implementation slot names the code that runs
  for:
  - proxy_of
- id: adminslot
  storage: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000f745e813b24a3442f1e20c748412de5dcea6c5f0'
  says: the proxy's admin slot names its admin
  for:
  - admin
- id: admincode
  code: '0xf745e813b24a3442f1e20c748412de5dcea6c5f0'
  is: contract
  says: the admin is a contract, not an empty address
  for:
  - upgradeable
- id: upgradesrc
  source: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  file: AdminUpgradeabilityProxy.sol
  line: 266
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can point the proxy at new code
  for:
  - upgradeable
- id: namesrc
  source: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  file: AdminUpgradeabilityProxy.sol
  line: 326
  has: contract AdminUpgradeabilityProxy is BaseAdminUpgradeabilityProxy, UpgradeabilityProxy {
  says: the source that serves this address declares the contract AdminUpgradeabilityProxy
  for:
  - name
- id: opcall
  call: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  fn: operator()(address)
  is: '0x56369651812cffd1ca21e75fcb56753d837b1271'
  says: the stored signing key today
  for:
  - what
- id: opslot
  storage: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  slot: '0x34'
  is: '0x00000000000000000000000056369651812cffd1ca21e75fcb56753d837b1271'
  says: the key sits in a storage slot the code can rewrite
  for:
  - what
- id: opgate
  call: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  data: '0x029ed60500000000000000000000000056369651812cffd1ca21e75fcb56753d837b1271'
  reverts_with: Operator only
  says: the key-replacing function answers only to the current key's holder
  for:
  - action
  - evidence-3
  - justification
  - what
- id: initclosed
  call: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  fn: initialize(address,address)
  args:
  - '0xdc8b02a0e591bad8d6b89d0753e97b3fa04eba01'
  - '0x56369651812cffd1ca21e75fcb56753d837b1271'
  reverts_with: Contract instance has already been initialized
  says: the setup function cannot run again, so nobody resets the key through it
  for:
  - notes
- id: signedstr
  bytecode: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  has: '0x4e6f74207369676e6564206279206f70657261746f72'
  says: the signed function requires the stored operator to have signed
  for:
  - evidence-1
  - what
- id: noncestr
  bytecode: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  has: '0x4e6f6e63652068617320616c7265616479206265656e207573656420666f72'
  says: each set of instruction parameters is accepted once
  for:
  - evidence-1
- id: authstr
  bytecode: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  has: '0x4f70657261746f72206973206e6f7420617574686f72697a656420746f206578'
  says: the recovered address must match the instruction's named signer
  for:
  - what
- id: execstr
  bytecode: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  has: '0x5472616e73616374696f6e206661696c656420647572696e6720657865637574'
  says: the signed transfer must succeed
  for:
  - notes
- id: onlystr
  bytecode: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  has: '0x4f70657261746f72206f6e6c79'
  says: the key-holding functions gate on the operator
  for:
  - notes
- id: erc1271absent
  selector: '0xceb69af77b961fbdd31ebae5e5b34506f2d5d611'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 acceptance for a signer with code
  for:
  - notes
- id: opacct
  code: '0x56369651812cffd1ca21e75fcb56753d837b1271'
  is: empty
  says: the key holder's account has no code today, so its signatures still recover
  for:
  - evidence-3
  - justification
  - what
- id: opnonce
  nonce: '0x56369651812cffd1ca21e75fcb56753d837b1271'
  is: 356
  says: the key holder has sent 356 transactions
  for:
  - evidence-3
- id: tx1
  tx: '0x1c4eced9981c16f978e66e9b6982186f81fb821245823111e5f6c74d84b26cd4'
  to: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  ok: true
  says: the signed path executed against this proxy in 2019
  for:
  - evidence-2
  - what
- id: wdcall
  call: '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  fn: withdraw(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: the withdrawal-named function succeeds from an outside account without any signature
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  is: 91775025
  says: the contract holds 91.775025 USDC
  for:
  - notes
- id: sai
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  is: 317408571505002800002
  says: the contract holds 317.408571505002800002 SAI
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e3b7d5f7bbf2829a88cecd749eaca51551c0562'
  is: 0
  says: the contract holds no ether
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e3b7d5f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as candidate INFORMATIONAL PQ-17. The refuter agreed after 17 checks of its own, with decisive
    reads: the signed-instruction path requires each item''s signer to equal the stored operator at slot 0x34 before
    the nonce check (naming a stranger reverts ''Not signed by operator''), a stale signature over fresh parameters
    reverts at the recovered-address comparison (''Operator is not authorized...''), the key-setter answers only
    to the operator (''Operator only'' from a stranger), no fixed gas on the ecrecover call (all 9 CALLs pass all-gas,
    no 610bb8 in the code), and no ERC-1271 selector. Mechanism, read in a decompiler: each instruction item''s
    parameters are hashed and marked single-use, ecrecover must return the named signer, then the signed data executes
    against the token; setup refuses to run again, and no pause, window, cap or phase stands on the path. Migration-notice
    condition stated through guards at the block: the operator''s account (0x56369651...) holds no code and has
    sent 356 transactions, a real operator-signed instruction transferred 1 SAI in 2019, and the contract is dormant
    (no call in the 90 days to the block; the study''s trace window shows 431 executions, all 2019). Rotation survives
    migration: a direct call from the holder''s own account still satisfies the operator comparison. One check added
    at settle time: namesrc, a source check citing the verified family source''s declaration of contract AdminUpgradeabilityProxy,
    because the node reads no name for unverified bytecode and the header fact needs its for: [name]. The refuter''s
    answer is in the row folder as refute.json. verify_card accepted the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The mechanism holds: the implementation's signed-instruction path requires each item's signer to equal the stored operator at slot 0x34 (signedstr, opslot) and each recovered address to equal that signer (authstr), each parameter hash is single-use (noncestr, execstr) and never exhausts, and no pause, window, cap or phase stands on the path; the proxy's implementation slot and admin slot are read (implslot, adminslot, admincode, upgradesrc) and setup refuses to run again (initclosed). The rotation path is open and survives migration: the key-setter answers only to the current key's holder (opgate, reverting 'Operator only' from a stranger), and a direct call from the holder's own account still satisfies the operator comparison, so the holder can rotate even after its account takes code. The migration-notice condition (step 6) is stated through guards at the block: the operator's account holds no code today and has sent 356 transactions (opacct, opnonce), a real operator-signed instruction transferred 1 SAI in 2019 (tx1), no ERC-1271 selector exists (erc1271absent), so nothing breaks until that account takes real code - then the recovery fails and the path stops; a delegation still recovers."
  claims: "53501bbe113ec8f589e01c604a694ed43cce6d402ced7bd14b63af07c9aa1d9d"
related: []
---

## What happens

This exchange moves its held tokens when its stored operator key signs the instruction. The code compares the recovered address with that key, which is still set; if the key's account takes real code, the recovery fails and the path stops until the holder rotates it.

## Evidence

- The [code that runs](https://etherscan.io/address/0xceb69af77b961fbdd31ebae5e5b34506f2d5d611) refuses an instruction not signed by the stored operator and accepts each set of parameters once.
- A [2019 transaction](https://etherscan.io/tx/0x1c4eced9981c16f978e66e9b6982186f81fb821245823111e5f6c74d84b26cd4) carried one operator-signed instruction that transferred 1 SAI out of the contract.
- The [key's account](https://etherscan.io/address/0x56369651812cffd1ca21e75fcb56753d837b1271) holds no code today, and the function that replaces the key refused a call from another account.

## Reviewer notes

### Mechanism

The proxy forwards to the code at 0xceb6…d611 (unverified; read in a decompiler). The signed function (selector 0xd4f5dc94) takes an array of {token, v, r, s, signer, timestamp, data}: per item it requires the signer to equal the stored operator (slot 0x34), requires the hash of the parameters to be unused and marks it, recovers ecrecover(keccak(parameters), v, r, s), requires it to equal that signer, then executes the signed data against the token. The key-setter (selector 0x029ed605) requires msg.sender == operator, emits the old and new operator and writes the new key. Guards at block 26,438,999: the key is set to 0x5636…1271, an account with no code and 356 transactions; each parameter hash is single-use and never exhausts; no pause, window, cap or phase stands on the path; setup refuses to run again. Dormant, not closed: no call in the 90 days to the block, the study's trace window shows 431 executions, all 2019, all recovering this address; only the holder's rotation or the admin's upgrade changes the guards. Under the change ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers); a direct call from the holder's own account still satisfies the operator comparison, so rotation stays possible after migrating too.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for a key holder with code: the final signature-acceptance selector (0x1626ba7e) is absent from the implementation's code.
- Ruled out: A fixed gas amount at the recovery: the precompile call forwards all remaining gas (GAS; CALL in the disassembly); no transaction of this contract is known to fail on its sender's gas limit.
- Ruled out: A direct execution without the signature: all 22 selectors in the dispatcher were read; only the signed function executes token transfers. The row's old claim (a user-signed order) does not fit: the only signer the code names is the stored operator.
- Ruled out: A rated re-check finding: the signature is checked in the same call that executes it, never stored for a later on-chain check.
- Ruled out: A reset of the key through setup: the setup function refuses to run again ('Contract instance has already been initialized').
- Ruled out: The family's other two copies: they hold nothing and had no calls in the study's window, so this card is this address alone.

### Questions

- Whether depositors have an exit that needs no signature: a withdrawal-named function runs from an outside account, but no check here shows it moving tokens, so who can recover the held tokens if the signed path dies is open.
- Who owns the tokens the contract holds: deposit functions credit per-address ledgers and a deposit event exists, but no check here names the owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
