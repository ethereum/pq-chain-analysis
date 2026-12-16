---
id: advancedshadowstaking-44e09fb3-rotate-signer-before-migrating
format: 2
title: Staking withdrawal signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the withdrawal signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  name: AdvancedShadowStaking
  code: verified
  code_url: https://etherscan.io/address/0x44e09fb365d0f67431d19d300b9a44e3062ecfca#code
  copies: 2
  family: 47ff9b36d5aee990262edd30479f1e8e
  upgradeable: 'no'
  admin: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new withdrawal signer with setTrustedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: stake-rec
  source: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  file: AdvancedShadowStaking.sol
  lines:
  - 36
  - 37
  has: require(trustedSigner[_rewardToken][signedBy].isValid == true, "signature check failed");
  says: stake recovers the signer with ECDSA and requires a stored trusted signer for the token
  for:
  - what
- id: wd-rec
  source: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  file: AdvancedShadowStaking.sol
  lines:
  - 65
  - 66
  has: address signedBy = _msgForSign.recover(_signature);
  says: withdraw recovers the signer with ECDSA and requires a stored trusted signer for the token
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  file: AdvancedShadowStaking.sol
  lines:
  - 83
  - 86
  has: function setTrustedSigner(address _rewardToken, address _signer, address _paymentAddress ,bool _isValid)
    public onlyOwner {
  says: the owner sets or disables a trusted signer and its payment address
  for:
  - action
  - evidence-3
  - justification
- id: pay-out
  source: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  file: AdvancedShadowStaking.sol
  line: 79
  has: IERC20(_rewardToken).safeTransferFrom(trustedSigner[_rewardToken][signedBy].paymentAddress, msg.sender, _amount);
  says: a withdrawal pays from the signer's payment address
  for:
  - evidence-1
  - what
- id: owner
  call: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  fn: owner()(address)
  is: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: 168
  says: the owner account has sent 168 transactions
  for:
  - action
- id: wd-valid
  call: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  fn: trustedSigner(address,address)(address,address,bool)
  args:
  - '0x34be5b8c30ee4fde069dc878989686abe9884470'
  - '0x051bf9e79bfb15a528b7e6a33041f749a47cbc38'
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  - 'true'
  says: the withdrawal signer seen in calldata is valid for SENATE, paying from this contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: st-off
  call: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  fn: trustedSigner(address,address)(address,address,bool)
  args:
  - '0x34be5b8c30ee4fde069dc878989686abe9884470'
  - '0xe48848bdf2e5f8f993fd8249d5e9ee16da44437f'
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  - 'false'
  says: the stake signer seen in calldata is disabled
  for:
  - notes
- id: bal
  call: '0x34be5b8c30ee4fde069dc878989686abe9884470'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  is: '240025000000000000000000'
  says: the contract holds 240,025 SENATE (18 decimals)
  for:
  - what
- id: sym
  call: '0x34be5b8c30ee4fde069dc878989686abe9884470'
  fn: symbol()(string)
  args: []
  is: SENATE
  says: the token is SENATE
  for:
  - what
- id: last-wd
  tx: '0xd0a7f339479c3dca659c15a90bfc3f801106199f989178a3312856fb2f3a8f4d'
  to: '0x44e09fb365d0f67431d19d300b9a44e3062ecfca'
  ok: true
  says: a withdrawal at block 25,169,607 succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-44e09fb3-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''New stakes are off: their signer is disabled'' is false as a contract fact. stake and
    withdraw check the same trustedSigner[token][signer] mapping, so the live signer 0x051bf9e79bfb15a528b7e6a33041f749a47cbc38
    can authorise new stakes now; only an earlier signer 0xe48848bd... is disabled. The card should say the same
    signer gates new stakes and withdrawals, and both stop if it migrates. (the card was edited after this answer)'
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AdvancedShadowStaking: stake and withdraw need an ECDSA signature from a trusted signer for SENATE;
    one signer is valid and withdrawals are live, paid from 240,025 SENATE held here; the owner (live EOA) can rotate
    with setTrustedSigner. Card check asked for the signer set; redrafted from all logs; second refuter''s one objection
    (stakes are not off) applied to what-2. Migration notice, INFORMATIONAL (was LOW).'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: withdraw recovers the signer with ECDSA against trustedSigner (AdvancedShadowStaking.sol:65-66), onlyOwner setTrustedSigner (83-86) can rotate it, and 0x051b is valid at the block; the cited tx at block 25,169,607 was signed by 0x051b."
  claims: "a82f6556d4aefde1e67769c4241fd6bbae33ba44329871f41f6ed99c5061b60f"
related: []
---

## What happens

Withdrawals pay out the SENATE it holds only with an ECDSA signature from a trusted signer the owner stores; one such signer is set and withdrawals still go through. If it moves to real code, withdrawals and new stakes both stop; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x44e09fb365d0f67431d19d300b9a44e3062ecfca#code) recovers the signature with ECDSA and requires a stored trusted signer for the token.
- [A withdrawal](https://etherscan.io/tx/0xd0a7f339479c3dca659c15a90bfc3f801106199f989178a3312856fb2f3a8f4d) went through; its signer is still set.
- [setTrustedSigner](https://etherscan.io/address/0x44e09fb365d0f67431d19d300b9a44e3062ecfca#code) lets the owner add or disable a signer and its payment address.

## Reviewer notes

### Mechanism

stake (lines 32-59) and withdraw (lines 61-81) recover the passed hash with OpenZeppelin ECDSA.recover and require trustedSigner[token][signer].isValid, then check the hash is the eth-signed hash of (sender, pid, amount, type, token). stake moves the user's tokens to the signer's paymentAddress; withdraw pays from that paymentAddress with transferFrom. setTrustedSigner (lines 83-86, onlyOwner) sets isValid and paymentAddress. Calldata of all 261 stake and withdraw calls since deployment (logs read in 2,000-block windows from block 14,011,370 to the pinned block) uses one token, SENATE (0x34be...4470): 160 stakes signed by 0xe488...437f and 101 withdrawals signed by 0x051b...cc38. At the block the stake signer is disabled (isValid false) and the withdrawal signer is valid, both with this contract as payment address; the contract approves itself for SENATE and holds 240,025 SENATE, so withdrawals of open positions pay from its own balance. The owner is 0x721d...ddb2, an account with no code and nonce 168. The source header comment reads 'Sidus Staking'; no project is set from a comment alone.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: stake and withdraw only compare the recovered address with the stored mapping (lines 36-37, 65-66).
- Ruled out: A direct exit without the signature: no other function closes a position or pays a user; setApprove (lines 88-90) lets the owner approve another contract to pull tokens held here.
- Ruled out: A fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which uses the ecrecover builtin with all gas.
- Ruled out: Path closed: the withdrawal signer is valid at the block and a withdrawal succeeded at block 25,169,607; only stakes are off, and the owner can re-enable them.
- Ruled out: Both signers seen in calldata are accounts with no code and no sent transactions at the block, so neither has moved to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
