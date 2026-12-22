---
id: depositsipa-195b63c9-fixed-signer
format: 2
title: A failed deposit's recovery stops once the recovery account has real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the recovery account takes real code, and the key fixed in the clone's code
  cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  name: DepositSIPA
  code: verified
  code_url: https://etherscan.io/address/0x195b63c9350d953ee06addd27ee99b24c9cb4a23#code
  copies: 4
  family: 80ee2a3c714c07e822e3d0547884e618
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Recover any balance with the recovery key before that account takes real code; the key cannot be replaced
  in this clone.
evidence_level: source
checks:
- id: rec-sign
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/SIPABase.sol
  line: 126
  has: ECDSA.recover(digest, signature) == _args().recoveryAddress
  says: recoverERC20 pays a target only on a signature that recovers to the recovery address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth-sign
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/SIPABase.sol
  line: 139
  has: ECDSA.recover(digest, signature) == _args().recoveryAddress
  says: recoverETH releases the clone's ETH on the same signature
  for:
  - evidence-1
  - what
- id: args
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/SIPABase.sol
  lines:
  - 146
  - 149
  has: abi.decode(Clones.fetchCloneArgs(address(this)), (Args))
  says: the recovery address is read from the clone's own immutable arguments, not from a caller
  for:
  - action
  - evidence-1
  - what
- id: route
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/SIPABase.sol
  lines:
  - 93
  - 111
  has: DEPOSIT_POOL.relayedDeposit(token, relayer, balance, routing.remainderRecipient, DEPOSIT_FEE)
  says: the other way out sends the whole balance to the deposit pool for the deposit's commitment
  for:
  - what
- id: sweep
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/SIPABase.sol
  lines:
  - 78
  - 91
  has: require(keccak256(intentData) == args.intentHash, Errors.SIPA__IntentDataMismatch())
  says: a sweep needs the deposit data whose hash was fixed when the clone was created
  for:
  - what
- id: rec-addr
  call: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  fn: recoveryAddress()(address)
  is: '0xfaee012a207f006dd03c08ebc7c29bd93cc9145e'
  says: the recovery address this clone accepts at the block
  for:
  - evidence-2
  - what
- id: rec-code
  code: '0xfaee012a207f006dd03c08ebc7c29bd93cc9145e'
  is: empty
  says: the recovery account has no code at the block, so its signatures still recover today
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6d29312301dfec9516be400739d776f1136703fd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signature holder through ERC-1271
  for:
  - what
- id: sweep-log
  logs: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  topic: '0x3e175a63b62c04fa5ad5d5cb69fdf8b957cd370c15e98551fc1b36040ae7a9f4'
  from: 25948292
  to: 25948292
  count: 1
  says: the clone emitted one Sweep event, in the block it was created in
  for:
  - evidence-3
  - what
- id: sweep-tx
  tx: '0xcf4553f1fd0d14505ba336ec5b6d02cdea202a9e820c11b14bc146a2e6d52041'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: the transaction that created and swept the clone succeeded
  for:
  - evidence-3
  - what
- id: pre-code
  code: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  at: 25948291
  is: empty
  says: the clone had no code before the block it was created in
  for:
  - evidence-3
  - what
- id: fixed-impl
  bytecode: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  has: 6d29312301dfec9516be400739d776f1136703fd
  says: the clone delegates to an implementation address written into its own code
  for:
  - admin
  - upgradeable
- id: rec-in-code
  bytecode: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  has: faee012a207f006dd03c08ebc7c29bd93cc9145e
  says: the recovery address is written into the clone's runtime code
  for:
  - action
  - justification
- id: no-impl-slot
  storage: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no upgradeable implementation slot is set
  for:
  - upgradeable
- id: no-admin-slot
  storage: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: no proxy admin slot is set
  for:
  - admin
- id: name
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: src/periphery/DepositSIPA.sol
  line: 9
  has: contract DepositSIPA is SIPABase {
  says: the verified source names the contract DepositSIPA
  for:
  - name
- id: dai-zero
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  is: 0
  says: the clone's DAI balance is 0 at the block
  for:
  - notes
- id: oz-ecdsa
  source: '0x195b63c9350d953ee06addd27ee99b24c9cb4a23'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call, not a signature checker with a fallback
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-195b63c9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DepositSIPA is a clone: an EIP-1167 proxy whose immutable arguments (intentHash, recoveryAddress,
    rollupVersion, resweepable) are appended to its runtime code at creation and read by _args() through Clones.fetchCloneArgs.
    recoverERC20 and recoverETH build an EIP-191 digest over (address(this), chainid, target, token, nonce) and
    require ECDSA.recover(digest, signature) == _args().recoveryAddress (SIPABase.sol lines 126 and 139), then send
    the whole balance to target. No function writes the recovery address and none compares the caller with it; the
    delegate target is fixed and no EIP-1967 or admin slot is set, so the key cannot be replaced; the implementation''s
    code holds no ERC-1271 selector. The clone''s own deposit was swept into the pool in the transaction that created
    it (block 25,948,292), and it holds $0 at the block. The row is moved from signed-shortcut-lost to fixed-signer
    (PQ-17) because recovery has no direct-call alternative and the key is immutable: a migration notice, INFORMATIONAL.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The clone's verified source reads its recovery address from immutable arguments appended to its own code (SIPABase.sol lines 146-149) and pays a target only when ECDSA.recover of an EIP-191 digest equals that address (lines 126 and 139); no function writes it, the delegate target is fixed and no EIP-1967 or admin slot is set, so the key cannot be replaced. The code holds no ERC-1271 selector, so a recovery account whose account takes real code cannot answer through its own code. The clone's own deposit was swept in the transaction that created it (one Sweep log at block 25,948,292, and no code at the address the block before), and its DAI balance is zero, so nothing is at stake now; the notice is correctly INFORMATIONAL under the migration-notice category. The title, What happens, Evidence, action and the header facts (name, upgradeable no, admin none) are each backed by the checks the brief lists."
  claims: "0379b12c20dc2f3491701b93979f7370dc06aa352b17dd4f4661f22d4eb11d28"
related: []
---

## What happens

This clone holds a deposit's tokens until a sweep moves them to the deposit pool. If the deposit fails, only a signature from the recovery address fixed in its code brings the balance back. Under EIP-8151 that signature fails once the recovery account has real code. Its own deposit was swept.

## Evidence

- The [verified source](https://etherscan.io/address/0x195b63c9350d953ee06addd27ee99b24c9cb4a23#code) sends the balance to a target when the signature recovers to the recovery address, which it reads from the clone's own arguments.
- The recovery address is [0xFaee…145e](https://etherscan.io/address/0xfaee012a207f006dd03c08ebc7c29bd93cc9145e), an account with no code at the block.
- Its own deposit went into the pool at block 25,948,292, when the clone emitted one Sweep event in [this transaction](https://etherscan.io/tx/0xcf4553f1fd0d14505ba336ec5b6d02cdea202a9e820c11b14bc146a2e6d52041).

## Reviewer notes

### Mechanism

DepositSIPA is a clone: an EIP-1167 proxy whose immutable arguments (intentHash, recoveryAddress, rollupVersion, resweepable) are appended to its runtime code at creation and read by _args() through Clones.fetchCloneArgs. sweep() checks the pool's rollupVersion and keccak256(intentData) == intentHash, then _route approves the pool and calls relayedDeposit, crediting the commitment; DepositSIPA sets no fee. recoverERC20 and recoverETH hash (address(this), chainid, target, token, nonce) into an EIP-191 digest and require ECDSA.recover(digest, signature) == _args().recoveryAddress, then send the whole balance to target. No function writes the recovery address or compares the caller with it. Under EIP-8151 ecrecover returns nothing once the recovery account has real code, so ECDSA.recover reverts and both recover functions stop; an EIP-7702 delegation still recovers. The clone's deposit was swept at block 25,948,292, in the transaction that created it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a direct call for the same act, which would make this a signed shortcut: the two recover functions take only a signature (SIPABase.sol lines 118-144) and no function compares the caller with the recovery address.
- Ruled out: an ERC-1271 path for a recovery account with real code: the implementation's runtime code holds no isValidSignature selector (check no-1271).
- Ruled out: a setter or an upgrade for the recovery address: it is read from the clone's immutable arguments (check args) and written into its runtime code (check rec-in-code); the delegate target is fixed there (check fixed-impl) and no EIP-1967 implementation or admin slot is set (checks no-impl-slot, no-admin-slot).
- Ruled out: value at stake now: the deposit was swept at block 25,948,292 (checks sweep-log, sweep-tx) and the DAI balance is 0 (check dai-zero); the row's value is the tool's, 0.
- Ruled out: the implementation used alone: _args() reverts with SIPA__NotClone when address(this) is the implementation (SIPABase.sol line 147), so this path belongs to clones; this address is a clone in use.
- Ruled out: a signature another party holds and the contract checks later: the recovery signature is checked in the same call that moves the balance (SIPABase.sol lines 123-129), so this is a notice.
- Ruled out: something that breaks with nobody migrating: the recovery is a plain ecrecover with all gas (check oz-ecdsa) and the dossier lists no replay of this address.
- Ruled out: the three other addresses that run this code: they are their own rows; every read here is this clone's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
