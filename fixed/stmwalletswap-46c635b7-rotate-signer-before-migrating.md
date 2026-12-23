---
id: stmwalletswap-46c635b7-rotate-signer-before-migrating
format: 2
title: StmWalletSwap's owner must hand over ownership before taking real code
status: candidate
severity: INFORMATIONAL
justification: Swaps need the owner's ECDSA signature; the owner can move ownership to a new key before migrating.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  name: StmWalletSwap
  code: verified
  code_url: https://etherscan.io/address/0x46c635b772115ad2c3df7abe0d35eb908abad4b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec9789a484dc48f96ec3a1ffece02d5baafb7a86'
value:
  usd: 127
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  line: 126
  has: require(_hashSwap.recover(_sign) == owner);
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  line: 72
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: swapcall
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  line: 106
  has: verifySign(_hashSwap, _sign, _tradeID);
  says: swap checks the owner's signature
  for:
  - what
- id: altcall
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  line: 153
  has: verifySign(_hashSwap, _sign, _tradeID);
  says: swapAltChain checks the owner's signature
  for:
  - what
- id: transfer
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  lines:
  - 18
  - 21
  has: function transferOwnership(address newOwner) public onlyOwner
  says: the owner can set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  fn: owner()(address)
  is: '0xec9789a484dc48f96ec3a1ffece02d5baafb7a86'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xec9789a484dc48f96ec3a1ffece02d5baafb7a86'
  is: empty
  says: the owner has no code yet
  for:
  - action
- id: l132
  source: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  file: StmWalletSwap.sol
  lines:
  - 130
  - 132
  has: function withdraw(address payable _to, address _token, uint256 _amount) external onlyOwner
  says: only the owner withdraws the held ETH, by direct call
  for:
  - whose
- id: no-1271
  bytecode: '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46c635b772115ad2c3df7abe0d35eb908abad4b8'
  is: '70376650000000000'
  says: holds 0.0704 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46c635b7-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: should be operator (swap liquidity funded by addEth, withdrawn only by owner); what: should
    state the dormancy (no call in 90 days, last signed swap in 2020) as the rule for dormant contracts with a live
    owner requires (the card was edited after this answer)'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StmWalletSwap (verified): a swap or cross-chain deposit runs only when the recovered signer is
    the owner (line 126), plain ecrecover, no ERC-1271; the owner, a live key account, can hand over ownership with
    transferOwnership. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate while its use is an open question.
    The refuter''s first objection is taken: whose is operator, since the ETH is the owner''s swap liquidity that
    only the owner withdraws (lines 130-132). Its second (state dormancy) is not: no check on the card''s block
    backs it without a wide log read.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source confirms that swap and swapAltChain need verifySign, which requires the ecrecover signer to equal owner, and that the owner can rotate with transferOwnership; the owner still withdraws by direct call, so liveness and INFORMATIONAL PQ-17 follow the migration-notice rule."
  claims: "5c0600e619e6eb581acf304adf19084c119f4b9da8102639c4916d78b594d0b8"
related: []
---

## What happens

StmWalletSwap runs a swap or a cross-chain deposit only when the owner signed the trade with ECDSA. If the owner's account takes real code, every new swap is refused; an EIP-7702 delegation keeps working.

## Evidence

- [verifySign](https://etherscan.io/address/0x46c635b772115ad2c3df7abe0d35eb908abad4b8#code) requires the recovered signer to equal the owner.
- [transferOwnership](https://etherscan.io/address/0x46c635b772115ad2c3df7abe0d35eb908abad4b8#code) lets the owner name a new owner.

## Reviewer notes

### Mechanism

swap (lines 97-123) and swapAltChain (lines 145-164) hash the trade terms and call verifySign (lines 125-128), which recovers the signer with ecrecover (line 72, all gas forwarded) and requires it to equal owner. transferOwnership (lines 18-22) lets the current owner set a new owner. At the block the owner is an account with no code and nonce 6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifySign has none (lines 125-128).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards all gas (line 72).
- Ruled out: a direct path for users doing the same act: swap and swapAltChain have no unsigned variant; the owner's withdraw and transferAltChain (lines 130-136, 166-173) move funds directly and need no signature.
- Ruled out: funds locked: withdraw sends to any address the owner names, so the owner's exits do not need its signature.

### Questions

- The dossier shows no call to this contract in the 90 days to the block and recoveries last in block 10,988,711; is the swap service still in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
