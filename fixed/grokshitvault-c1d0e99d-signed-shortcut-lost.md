---
id: grokshitvault-c1d0e99d-signed-shortcut-lost
format: 2
title: GrokShit vault's relayed mint refuses users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves its account to real code; it can still withdraw and mint directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  name: GrokShitVault
  code: verified
  code_url: https://etherscan.io/address/0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d482f8c624fe43aa705e82f3165d1bfec10db29'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors to withdraw and mint on the token directly before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  lines:
  - 110
  - 111
  has: require(recovered == minter, "invalid signature");
  says: the permit's ECDSA signer must be the minter named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: relayer-only
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  line: 97
  has: require(msg.sender == relayer, "only relayer");
  says: only the relayer can submit a permit
  for:
  - what
- id: mintfor-call
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  lines:
  - 114
  - 122
  has: 'token.mintFor{value: cost}(minter, slots);'
  says: the cost comes from the minter's deposit and the token mints to the minter
  for:
  - what
- id: withdraw
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  lines:
  - 67
  - 72
  has: '(bool ok,) = payable(msg.sender).call{value: bal}("");'
  says: a depositor takes back its deposit by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  lines:
  - 59
  - 61
  has: deposits[msg.sender] += msg.value;
  says: deposits are recorded per user
  for:
  - notes
- id: setrelayer
  source: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  file: src/GrokShitVault.sol
  line: 128
  has: function setRelayer(address _relayer) external onlyOwner {
  says: only the owner can change the relayer
  for:
  - what
- id: relayer
  call: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  fn: relayer()(address)
  args: []
  is: '0x5d482f8c624fe43aa705e82f3165d1bfec10db29'
  says: the relayer at the block
  for:
  - what
- id: owner
  call: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  fn: owner()(address)
  args: []
  is: '0x5d482f8c624fe43aa705e82f3165d1bfec10db29'
  says: the owner is the same key as the relayer
  for:
  - what
- id: owner-eoa
  code: '0x5d482f8c624fe43aa705e82f3165d1bfec10db29'
  is: empty
  says: the owner and relayer is an account with no code
  for:
  - what
- id: token
  call: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  fn: token()(address)
  args: []
  is: '0xcc316f368e97dc0c07a60d76dd838db51ae37569'
  says: the token the vault mints
  for:
  - what
- id: tok-name
  call: '0xcc316f368e97dc0c07a60d76dd838db51ae37569'
  fn: name()(string)
  args: []
  is: GrokShit
  says: the token is named GrokShit
  for:
  - what
- id: vault
  call: '0xcc316f368e97dc0c07a60d76dd838db51ae37569'
  fn: vault()(address)
  args: []
  is: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  says: the token's mintFor trusts this vault
  for:
  - what
- id: remaining
  call: '0xcc316f368e97dc0c07a60d76dd838db51ae37569'
  fn: slotsRemaining()(uint256)
  args: []
  is: '20976'
  says: 20,976 mint slots remain
  for:
  - what
- id: tok-mint
  source: '0xcc316f368e97dc0c07a60d76dd838db51ae37569'
  file: src/GrokShit.sol
  lines:
  - 44
  - 60
  has: _mint(msg.sender, tokenAmount);
  says: anyone can mint on the token directly by paying ETH
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  is: '120000000000000'
  says: the vault holds 0.00012 ETH
  for:
  - notes
- id: dep-8d98
  call: '0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f'
  fn: deposits(address)(uint256)
  args:
  - '0x8d98d6c761f65e2d44d7316852e53cd0a1a8e929'
  is: '120000000000000'
  says: the whole balance is one user's recorded deposit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1d0e99d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only signed path, live, direct path remains; PQ-19 INFORMATIONAL. Corrected
    after the verifier''s note.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithPermit requires ECDSA.recover == minter (GrokShitVault.sol:110-111); withdraw (67-74) and GrokShit.mint (44-60) stay direct; live: vault set, 20,976 slots, relayer EOA"
  claims: "bd6d40c11fdbaab0c819ffd47164eafbd6c58268cbc46fd223f26f2403dd4b2b"
related: []
---

## What happens

This vault mints GrokShit for a user from its ETH deposit when the relayer brings the user's ECDSA permit. It is live: the token trusts it, slots remain, and the owner is the relayer. A user whose account takes real code is refused (EIP-7702 delegation works) but can withdraw and mint directly.

## Evidence

- [mintWithPermit](https://etherscan.io/address/0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f#code) requires that ECDSA recovers the minter named in the permit.
- [withdraw](https://etherscan.io/address/0xc1d0e99d92e8f32d28255b8e546f7fe6f03d410f#code) returns a user's deposit with no signature.

## Reviewer notes

### Mechanism

mintWithPermit (GrokShitVault.sol 90-125) requires msg.sender == relayer, 1-10 slots, the minter's current nonce and maxSlots, recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol 190) and requires it to equal the minter, then pays ETH_PER_SLOT * slots from deposits[minter] into token.mintFor(minter, slots). The token's mintFor accepts only its vault, which is this address; 20,976 slots remain. The relayer is the owner's key, an account with no code; setRelayer (owner only) changes it. A user can withdraw its deposit by a direct call (lines 67-74) and call the token's public mint (GrokShit.sol 44-60) with the same 10-slot per-address cap. The 120,000,000,000,000 wei the vault holds equals one depositor's recorded deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: mintWithPermit calls ECDSA.recover only (line 110), with no code check.
- Ruled out: a closed path: the token names this vault and cannot change it (setVault only once, GrokShit.sol 95), and slots remain.
- Ruled out: locked funds: withdraw (lines 67-74) returns a deposit to its depositor by a direct call, with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
