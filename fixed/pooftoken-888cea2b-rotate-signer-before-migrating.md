---
id: pooftoken-888cea2b-rotate-signer-before-migrating
format: 2
title: Poof Token verifications stop if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key holder moves that account to real code, and the owner can rotate
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  name: PoofToken
  code: verified
  code_url: https://etherscan.io/address/0x888cea2bbdd5d47a4032cf63668d7525c74af57a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x173fe59da4deaebb2f44a6d52fcccbedf2c43028'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  line: 1354
  has: address recovered = ecrecover(prefixedHash, _v, _r, _s);
  says: each verification is one ECDSA recovery of the caller's signature
  for:
  - evidence-1
  - what
- id: compare
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 1356
  - 1361
  has: recovered == _signerAddress
  says: the recovered address must be the stored signer, else the call reverts
  for:
  - evidence-1
  - what
- id: verify-gate
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 1349
  - 1350
  has: require(tradingOpen
  says: the verification needs trading open, which the trading-open call shows it is
  for:
  - notes
- id: gate
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 989
  - 993
  has: require(humanVerified[to] == true
  says: on a buy, while the gate is on, the recipient must be verified unless excluded from the limits
  for:
  - notes
- id: setter
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 1177
  - 1180
  has: function setSignerAddress(address signerAddress) public onlyOwner
  says: only the owner replaces the stored signer, and a zero signer is refused
  for:
  - justification
  - what
- id: gate-setter
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 1121
  - 1123
  has: function setHumanVerificationRequired(bool onoff) public onlyOwner
  says: the owner can switch the verification gate on or off
  for:
  - notes
- id: flag-order
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 854
  - 860
  has: bool private humanVerificationRequired = true;
  says: seven flags declared in order; the human-verification gate is the seventh and last
  for:
  - notes
- id: open-trading
  source: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  file: PoofToken.sol
  lines:
  - 1078
  - 1080
  has: require(!tradingOpen
  says: trading can only be opened, never closed, so the verification path cannot be shut
  for:
  - notes
- id: flags-word
  storage: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000100010001'
  says: 'the flags word shows the private seventh flag humanVerificationRequired at 0: the gate is off'
  for:
  - what
- id: signer-slot
  storage: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  slot: '0x30'
  is: '0x000000000000000000000000b08981501f6af6c3018e024d0d4f74c91c4f02ce'
  says: the stored signer address, the slot after the three wallet slots
  for:
  - justification
  - what
- id: wallets
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: marketingWalletAddress()(address)
  is: '0x995f2de133e2c8bd2c17a1fddfd3570e624a0d59'
  says: the wallet getter matching slot 45, read to anchor the slot layout the signer slot follows
  for:
  - notes
- id: trading-open
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: tradingOpen()(bool)
  is: true
  says: trading is open at the block, so the verification path is reachable
  for:
  - what
- id: cooldown-off
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: cooldownEnabled()(bool)
  is: false
  says: another flag getter matching the flags word, anchoring its packing
  for:
  - what
- id: launch-block
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: tradingOpenBlock()(uint256)
  is: 16436547
  says: trading opened at block 16,436,547, just before the launch verification burst
  for:
  - evidence-2
- id: owner
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: owner()(address)
  is: '0x173fe59da4deaebb2f44a6d52fcccbedf2c43028'
  says: the owner that can replace the signer at the block
  for:
  - justification
  - what
- id: slot-proves
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: verifyHuman(uint8,bytes32,bytes32)()
  args:
  - 28
  - '0x71805a16569d8edce4318d1c9e17f0454db232e75d29892df9b3c89d73dae8c4'
  - '0x718fbee0c2ac7bf281231e04396ed74ac58b0cb03dce54261624c99e50739645'
  from: '0xa72892577bcab40d0c92ea9e5764226ec7536cbf'
  override:
    '0x888cea2bbdd5d47a4032cf63668d7525c74af57a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000030': '0x000000000000000000000000a72892577bcab40d0c92ea9e5764226ec7536cbf'
  is: null
  reverts: false
  says: 'with the signer slot replaced by a test address, that address''s signature verifies: the slot is the compared
    value'
  for:
  - what
- id: foreign-sig
  call: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  fn: verifyHuman(uint8,bytes32,bytes32)()
  args:
  - 28
  - '0x71805a16569d8edce4318d1c9e17f0454db232e75d29892df9b3c89d73dae8c4'
  - '0x718fbee0c2ac7bf281231e04396ed74ac58b0cb03dce54261624c99e50739645'
  from: '0xa72892577bcab40d0c92ea9e5764226ec7536cbf'
  reverts_with: Human not verified.
  says: 'the same signature without the replaced slot reverts: another address does not verify'
  for:
  - what
- id: signer-code
  code: '0xb08981501f6af6c3018e024d0d4f74c91c4f02ce'
  is: empty
  says: the signer's account holds no code today, an ordinary key account
  for:
  - justification
  - what
- id: owner-code
  code: '0x173fe59da4deaebb2f44a6d52fcccbedf2c43028'
  is: contract
  bytes: 171
  says: the owner is a contract, not a dead key
  for:
  - notes
- id: launch-logs
  logs: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  topic: '0xe385c2eb95e37ee2cdf02c6a43e5d1ae3ccdc71f092306f1b23574eae3cddc85'
  from: 16436560
  to: 16436808
  count: 742
  says: 742 verifications in the launch burst, the last in block 16,436,808
  for:
  - evidence-2
- id: launch-tx
  tx: '0xd9c5722b5dd3584a6e1a233cdbcb285053b0eecca6bf6e50b4c0f9034e597b66'
  to: '0x888cea2bbdd5d47a4032cf63668d7525c74af57a'
  ok: true
  says: a launch verification call to this token succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888cea2b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 (and its flags-word check): the human-verification gate is OFF at block 26,438,999, not
    on - slot 0xc = 0x...0100010001 has only bytes 0, 2, 4 set; the seven consecutive flag bools (PoofToken.sol
    854-860) pinned by five public getters put the private seventh flag, humanVerificationRequired, at byte 6 =
    0, so unverified wallets can buy today; the card''s ''the gate on'' also contradicts its own trading-open()=true
    check, since no packing of seven bools yields the four set flags that reading n (the card was edited after this
    answer)'
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoofToken (bytecode evidence, card stays a candidate): a new wallet reaches humanVerified only
    through a verifyHuman signature that recovers to the stored signer in slot 0x30 (owner-replaceable by setSignerAddress;
    the slot claim proven by the author''s executed override probe, re-run by submit), with no ERC-1271 ask. Corrected
    while settling on the refuter''s objection, which the reader confirmed with the flags word and the public getters:
    the human-verification gate is OFF at the block — five public getters pin the flag word''s bytes (trading, swap
    and fees on; cooldown and transfer fees off), leaving the private humanVerificationRequired at byte six 0 —
    so unverified wallets buy today, only verifyHuman dies if the signer''s account takes real code, and the gate
    returns only if the owner (a live 1-of-2 Safe) re-enables it; the signer should be rotated before any re-enable.
    The mechanism note was rewritten to the same reading (one code-description sentence about the gate''s on-branch
    remains, quoting the source''s behavior while the gate is on). Re-rated LOW to INFORMATIONAL: PQ-17 migration
    notice with dormancy stated; an EIP-7702 delegation keeps working. Open question kept: whether any verifyHuman
    succeeded between the recovery table''s end (block 16,436,808) and the block (needs a log read wider than the
    node''s 1,000-block limit). The first refuter agreed with the original draft; the gate-off correction is the
    reader''s, kept as refute-before-edit.json.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: reads at 0x1936D57 confirm the gate off (flags word 0x100010001, byte 6; five getters match), one ecrecover vs the slot-0x30 signer, owner-replaceable; PQ-17 fits."
  claims: "52cc73783b04453d871acf79758533745096ffd3456ca2588360d7d76b26424c"
related: []
---

## What happens

The human-verification gate is off at the block, so unverified wallets can buy today. A new wallet is verified only by a signature from the stored signer. If that account takes real code, verification fails until the owner replaces the signer; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x888cea2bbdd5d47a4032cf63668d7525c74af57a#code) checks each verification with one ECDSA recovery against the stored signer address.
- The token ran 742 verifications in a burst at launch ([example call](https://etherscan.io/tx/0xd9c5722b5dd3584a6e1a233cdbcb285053b0eecca6bf6e50b4c0f9034e597b66)).

## Reviewer notes

### Mechanism

verifyHuman (lines 1349-1362) recovers the caller's signature with one ecrecover (line 1354) and, when the recovered address equals the stored signer (line 1356), sets the caller's flag; otherwise it reverts "Human not verified.". The gate sits in _transfer (lines 989-993): on a buy, while the gate flag is on, the recipient must already be verified unless the max-transaction limits exclude it. The flag mapping is written only at construction and by verifyHuman. The stored signer (slot 48) is written only by the constructor (line 939) and setSignerAddress (line 1179), which is onlyOwner; setHumanVerificationRequired (line 1121) switches the gate. Read at the block: the gate flag is off (the flags word byte six reads 0), trading is open, and the signer slot holds 0xb08981501f6af6c3018e024d0d4f74c91c4f02ce. The signer's account holds no code and has never sent a transaction, so it is a live offline key. owner() is 0x173fe59da4deaebb2f44a6d52fcccbedf2c43028, a forwarding contract delegating to a live contract, so nothing read shows the rotation path dead. Under the change the recovery returns nothing for an account with real code, so verifications revert until the owner installs another signer; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or any second path for a signer with code: the only recovery in the source is the one ecrecover in verifyHuman (line 1354) and the source has no isValidSignature call.
- Ruled out: The signed path closed for good: trading is open at the block and the only writer of tradingOpen is openTrading (line 1078), which requires it false and sets it true, so the path cannot be closed by anyone.
- Ruled out: A fixed gas amount on the recovery, or a real transaction failing on its sender's gas limit: no constant gas at the recovery and no replay of this address on record, so nothing fails with nobody migrating.
- Ruled out: A held signature rechecked later (a voucher or channel shape): the signature is checked and its effect lands in the same call; no later on-chain check of a stored signature exists in the source.
- Ruled out: This address being unused template code: it is the token itself, called five times in the 90 days before the block, and the family has no other address.
- Ruled out: A direct way to become verified without a signature: the verified mapping is written only at construction and by verifyHuman, and no owner function marks wallets verified.

### Questions

- The study's recovery table ends at block 16,436,808 and its 90-day trace of this address shows no verification call; whether any verifyHuman succeeded between that launch burst and the pinned block needs a log read wider than the node now allows (over 1,000 blocks).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
