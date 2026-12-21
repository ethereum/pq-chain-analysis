---
id: gaslessusdcdepositrelay-ac5544de-signed-shortcut-lost
format: 2
title: Gasless USDC deposits refuse depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a depositor that moves its account to real code loses the gasless path; direct deposits stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  name: GaslessUSDCDepositRelay
  project: paravel
  code: verified
  code_url: https://etherscan.io/address/0xac5544de9a295ca40bbad818f25db2c3c152022b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe42c03cb1999e345fde8465caaf4b4379143375f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell depositors whose accounts will take real code to deposit through the vault's Teller directly; the relay
  refuses them.
evidence_level: source
checks:
- id: ecdsa
  source: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  file: src/GaslessUSDCDepositRelay.sol
  line: 183
  has: address signer = ECDSA.recover(digest, intentSignature);
  says: the intent signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  file: src/GaslessUSDCDepositRelay.sol
  line: 184
  has: require(signer == intent.depositor
  says: the recovered address must be the depositor named in the intent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bulk
  source: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  file: src/GaslessUSDCDepositRelay.sol
  line: 235
  has: shares = teller.bulkDeposit(address(usdc), intent.amount, intent.minimumMint, intent.depositor);
  says: the relay deposits the depositor's USDC into the vault and the shares are minted to the depositor
  for:
  - what
- id: project
  source: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  file: src/GaslessUSDCDepositRelay.sol
  line: 139
  has: EIP712("ParavelGaslessDepositRelay", "1")
  says: the verified source names Paravel as the relay's team
  for:
  - project
  - what
- id: paused
  call: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  fn: paused()(bool)
  is: false
  says: the relay is not paused at the block
  for:
  - evidence-2
- id: usdc
  call: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the relay's token is USDC
  for:
  - what
- id: teller
  call: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  fn: teller()(address)
  is: '0x744c20d4f96667a38c4375b16ac88141257169f0'
  says: the relay deposits through this Teller
  for:
  - evidence-3
- id: sim
  call: '0xac5544de9a295ca40bbad818f25db2c3c152022b'
  data: '0xb213eaf10000000000000000000000000bc2e562464029310424181e402129c9b8e8991900000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419b0ccb00c11eecb2099190ced4a9a287fb7fdac25dbca19117cc6baadc4469b11faa039c87d9defcaa62d306cf27687fc02efba3cda9186b88ef091507f14e1b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0xfc4bac0747025e1c7b56934481979f484ff522208c0626bc9da80222c65f3348': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0xa2b16f3a0742d0bc0ad0ed8c318107b1cbb63c001a9a73fd05609cc60d86d8a2': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: '0x00000000000000000000000000000000000000000000000000000000000f41f5'
  says: a relayed 1 USDC deposit signed with ECDSA by a funded test key succeeds at the block, so every guard on
    the signed path is open
  for:
  - evidence-2
  - what
- id: direct
  call: '0x744c20d4f96667a38c4375b16ac88141257169f0'
  fn: deposit(address,uint256,uint256)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1000000
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: TRANSFER_FROM_FAILED
  says: a direct deposit passes the Teller's caller, pause, asset and cap checks and stops only at the token pull,
    for lack of an allowance
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac5544de, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''an EIP-7702 delegation keeps working'' is not established for the gasless path: the
    intent check still recovers, but USDC (FiatTokenV2_2) checks the permit of any account with code, a 7702-delegated
    one included, through ERC-1271, so it works only if the delegate answers ERC-1271 for the key or the depositor
    already approved the relay; the card should say only that the relay''s intent check still accepts a 7702-delegated
    depositor (USDC runs FiatTokenV2_2 at the block: read p1) (the card was edited after this answer)'
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Paravel''s gasless USDC deposit relay: the deposit intent must recover with ECDSA to the depositor,
    and the vault''s Teller takes direct deposits. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    confirmed. The refuter disagreed with the claim that a 7702-delegated depositor keeps the gasless path, since
    USDC''s permit asks such an account through ERC-1271; the reader narrowed it to the relay''s own intent check.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayDeposit requires the ECDSA intent signer to be the depositor (ecdsa, match); relay live (paused, sim); the Teller's direct deposit is open (teller, direct); team named (project)"
  claims: "d47254f0df642b1443bf1d85c396e829e988a5f71fd7dfccca3a18a112254f59"
related: []
---

## What happens

This relay deposits a user's USDC into Paravel's USDC vault at no gas cost to the user, if the user signs a deposit intent with ECDSA. A depositor whose account takes real code can no longer use it; its intent check still accepts an EIP-7702-delegated one. The vault still takes a direct deposit.

## Evidence

- [relayDeposit](https://etherscan.io/address/0xac5544de9a295ca40bbad818f25db2c3c152022b#code) recovers the intent signature with ECDSA and requires it to be the depositor's.
- The relay is not paused, and a relayed deposit simulated at the block [succeeds](https://etherscan.io/address/0xac5544de9a295ca40bbad818f25db2c3c152022b#readContract).
- The vault's [Teller](https://etherscan.io/address/0x744c20d4f96667a38c4375b16ac88141257169f0#code) takes a deposit from any caller at the block.

## Reviewer notes

### Mechanism

relayDeposit (lines 161-238) checks the deadline and a per-depositor nonce, hashes the DepositIntent with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal intent.depositor (lines 183-184). It then tries USDC's permit (try/catch, lines 201-213), pulls the USDC with safeTransferFrom (line 214), approves the vault and calls the Teller's bulkDeposit, which mints shares straight to the depositor (line 235). Guards on the path: whenNotPaused (owner can pause and unpause), the deadline, the nonce, the ECDSA match, the allowance, and the Teller's own checks (the relay's role for bulkDeposit, the Teller's pause, the asset's allowDeposits, the deposit cap). Under EIP-8151 ecrecover returns nothing for a depositor with real code, ECDSA.recover reverts, and the depositor cannot use the relay. The same act stays open: the Teller's deposit(), which the simulated direct call shows open to any caller at the block, after the depositor approves the vault; it applies the vault's share lock to the depositor, which bulkDeposit does not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for depositors with code: relayDeposit has none, only ECDSA.recover (lines 183-184).
- Ruled out: a signature others relied on and checked later: the intent is checked in the same call that uses it, so this is not a voided signature.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA.recover with no gas constant; the scanner found none, and no replay of this address fails.
- Ruled out: entry only by one's own signature: the Teller's deposit() is a direct path for the same deposit (check direct).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
