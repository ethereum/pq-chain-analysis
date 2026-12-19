---
id: warbonds-cacb0a5b-rotate-signer-before-migrating
format: 2
title: WarBonds allowlist vouchers stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  name: WarBonds
  code: verified
  code_url: https://etherscan.io/address/0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
value:
  usd: 705
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  line: 2466
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher is recovered with ECDSA and compared with the signer passed in, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  line: 2382
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: the allowlist claim requires a voucher from the stored signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  line: 2375
  has: require(isAllowlistClaimActive, "Allowlist claim is off");
  says: the allowlist claim runs only while it is switched on
  for:
  - what
- id: setsigner
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  lines:
  - 2469
  - 2471
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: toggle
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  lines:
  - 2481
  - 2483
  has: function setAllowlistClaimActive() public onlyOwner {
  says: the owner can switch the allowlist claim on and off
  for:
  - what
- id: withdraw
  source: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  file: WarBonds.sol
  lines:
  - 2520
  - 2522
  has: '(bool success, ) = payable(withdrawAddress).call {value: address(this).balance}("");'
  says: the owner withdraws the whole ETH balance to withdrawAddress
  for:
  - whose
- id: signer
  call: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  fn: signer()(address)
  is: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  says: the stored signer at the block
  for:
  - what
- id: signereoa
  code: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  is: empty
  says: the signer's account has no code, so it signs today
  for:
  - what
- id: active
  call: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  fn: isAllowlistClaimActive()(bool)
  is: 'false'
  says: the allowlist claim is off at the block
  for:
  - what
- id: owner
  call: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  fn: owner()(address)
  is: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  says: the owner who can replace the signer and switch the claim on
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  min: 2479
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
- id: withdrawto
  call: '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  fn: withdrawAddress()(address)
  is: '0x3978a70acce93153f524e8fcdcba1e3ace0ac05b'
  says: withdrawals go to the owner's address
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b'
  is: '390550000000000000'
  says: the contract holds 0.39055 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cacb0a5b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WarBonds (verified NFT): free allowlist mints need a voucher whose ECDSA recovery equals the
    stored signer (no ERC-1271), and the owner, a live account with no code, can replace it with setSigner. A signer
    that takes real code makes every voucher fail until then: a migration notice (PQ-17), re-rated from the old
    LOW to INFORMATIONAL, impact liveness. Allowlist claims are off at the block, and the owner can switch them
    on (dormant, not closed). The 0.39 ETH is sale proceeds that withdraw sends to the owner (operator). The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokensWithAllowlist requires a voucher from signer (WarBonds.sol:2382), _verifySignature is ECDSA.recover only (2466); setSigner and the claim toggle are onlyOwner, a live EOA"
  claims: "7d9cf79c6c6ac409c84011bb87a396dbc7f52d924876f108bd66b0770f392e57"
related: []
---

## What happens

WarBonds mints free allowlist tokens only with a voucher from one stored signer key, checked by ECDSA. Allowlist claims are off at this block; the owner can switch them on and replace the signer. If the signer's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xcacb0a5bb1f52f00a14bda0dc85de81392b2892b#code) compares the stored signer with the ECDSA recovery of the voucher, and setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

claimTokensWithAllowlist (WarBonds.sol, lines 2372-2386) requires isAllowlistClaimActive, hashes msg.sender, id and amount, and calls _verifySignature(signer, hash, voucher) (line 2382). _verifySignature (lines 2465-2467) compares the stored signer with OpenZeppelin ECDSA.recover of the eth-signed hash; there is no ERC-1271 branch. The signer at the block is 0x2f2a13462f6d4af64954ee84641d265932849b64, an account without code. setSigner (lines 2469-2471, onlyOwner) replaces it; setAllowlistClaimActive (lines 2481-2483, onlyOwner) toggles the claim, which is off at the block. The owner 0x3978a70acce93153f524e8fcdcba1e3ace0ac05b is an account without code that has sent 2,479 transactions. withdraw (lines 2520-2522, onlyOwner) sends the whole ETH balance to withdrawAddress, which is the owner: the 0.39 ETH held is sale proceeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 2465-2467).
- Ruled out: a direct call doing the same act: buyTokensWithEth and buyTokensWithERC20 are paid purchases, and reserveToken and mintBatch mint only to the owner, so none replaces a free allowlist claim.
- Ruled out: the path closed for good: the claim is off, but the owner is a live account that can switch it on (setAllowlistClaimActive) and set a signer.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call through Solidity, which forwards all gas.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
