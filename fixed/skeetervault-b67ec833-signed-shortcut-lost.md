---
id: skeetervault-b67ec833-signed-shortcut-lost
format: 2
title: SkeeterAI vault buyers whose accounts take real code lose signed mints
status: confirmed
severity: INFORMATIONAL
justification: Only the signed mint is lost; buyers still mint and withdraw by direct calls that need no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  name: SKEETERVault
  project: skeeterai
  code: verified
  code_url: https://etherscan.io/address/0xb67ec8336500d5d44ec497e15945b67f71160c03#code
  copies: 1
  upgradeable: 'no'
  admin: '0x558e3c1dd7c7a24d8b61115e8f60e20735a76fec'
value:
  usd: 515
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell buyers to mint with mint() or withdraw their vault balance before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  line: 293
  has: address recovered = ECDSA.recover(_hashPermit(permit), signature);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  line: 294
  has: if (recovered != permit.signer) revert BadSignature();
  says: the recovered address must be the permit's signer
  for:
  - evidence-1
  - justification
  - what
- id: permit-spend
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  lines:
  - 161
  - 171
  has: _vaultBalances[user] -= cost;
  says: after the permit check, mintWithPermit pays the mint from the signer's vault balance
  for:
  - evidence-1
  - what
- id: direct-mint
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  lines:
  - 128
  - 137
  has: token.mintPublic(msg.sender, tokenAmount);
  says: mint() sells slots to the caller for the ETH it sends, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  lines:
  - 116
  - 123
  has: '(bool ok,) = msg.sender.call{value: amount}("");'
  says: withdraw() pays the caller its own vault balance, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: slots
  call: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  fn: totalMintedSlots()(uint256)
  is: '238'
  says: 238 slots are sold
  for:
  - what
- id: remaining
  call: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  fn: remainingPublicSlots()(uint256)
  is: '21762'
  says: 21,762 of 22,000 public slots remain
  for:
  - what
- id: proceeds
  call: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  fn: totalProceeds()(uint256)
  is: '285600000000000000'
  says: the owner's unclaimed sale proceeds are 0.2856 ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  is: '285600000000000000'
  says: the contract holds 0.2856 ETH, exactly its proceeds, so users' vault balances sum to nothing
  for:
  - whose
- id: team
  source: '0xb67ec8336500d5d44ec497e15945b67f71160c03'
  file: src/SKEETERVault.sol
  line: 2
  has: '// Website: https://skeeterai.xyz'
  says: the verified source names SkeeterAI's website
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b67ec833, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SKEETERVault: mintWithPermit checks an ECDSA signature only; buyers keep mint() and withdraw()
    as direct calls. PQ-19, INFORMATIONAL (re-rated from LOW); the ETH held equals unclaimed proceeds, the operator''s.
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithPermit requires ECDSA.recover == permit.signer (SKEETERVault.sol:293-294); mint() and withdraw() (lines 116-146) do the same acts with no signature; node values match"
  claims: "a5a19ef0d919566d4b04474774f5e70f5f16d0f7ec3e507293aa9c5aca879cdf"
related: []
---

## What happens

SkeeterAI's vault sells SKEETER tokens by direct payment, or from a deposited balance when the buyer signs a permit with ECDSA. A buyer whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The sale is open: 238 of 22,000 slots sold.

## Evidence

- [mintWithPermit](https://etherscan.io/address/0xb67ec8336500d5d44ec497e15945b67f71160c03#code) spends the vault balance only if the ECDSA signer is the permit's signer.
- [mint and withdraw](https://etherscan.io/address/0xb67ec8336500d5d44ec497e15945b67f71160c03#code) take no signature: the caller pays or is paid directly.

## Reviewer notes

### Mechanism

mintWithPermit (lines 148-174) lets the relayer or the permit's signer (line 155) mint for permit.signer, paid from that user's vault balance (line 168). _validatePermit (lines 286-299) recovers the EIP-712 permit hash with OpenZeppelin ECDSA.recover (line 293) and reverts unless it equals permit.signer (line 294); even the signer calling itself must sign. Under EIP-8151 a signer with real code recovers nothing, so the path reverts for it. mint (lines 128-146) sells the same slots to msg.sender for msg.value with no signature, and withdraw (lines 116-126) returns the caller's vault balance with a full-gas call. At block 26,438,999 the contract holds 0.2856 ETH, equal to totalProceeds, the owner's sale proceeds claimable by claimProceeds; deposits not yet spent sum to nothing. The SKEETER token at 0x86fd...45a3 names this address as its vault().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _validatePermit calls only ECDSA.recover (line 293), with no code check.
- Ruled out: a rated issue: no gas amount is fixed (ECDSA.recover uses the ecrecover precompile with all gas), and nothing is locked: withdraw and mint need no signature.
- Ruled out: a closed path: the sale is open (238 slots sold of 22,000) and the relayer is set to 0x573fb4e25ddfa51599fb17eeac90a6d7ea8c5d95.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
