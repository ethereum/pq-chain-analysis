---
id: etherwithdraw-1dfbb890-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signer key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dfbb890e3751f24250c9dd331b6a12240bc2928'
  name: EtherWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code
  proxy_of: '0x20562d27198b52ac6085949cf6bb589816aa9184'
  copies: 2
  family: b9c2d30e85b79f10eccc5fca836d3967
  upgradeable: 'yes'
  admin: '0x8f8bf2eb2ac8744b7de896ec0092a0d1c53062df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x20562d27198b52ac6085949cf6bb589816aa9184'
  file: EtherWithdraw.sol
  line: 76
  has: return ecrecover(message, v, r, s) == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x20562d27198b52ac6085949cf6bb589816aa9184'
  file: EtherWithdraw.sol
  lines:
  - 39
  - 56
  has: payable(msg.sender).transfer(value);
  says: claimRewards checks the signature over caller, value, nonce and chain id, then pays the caller
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x20562d27198b52ac6085949cf6bb589816aa9184'
  file: EtherWithdraw.sol
  lines:
  - 23
  - 25
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x20562d27198b52ac6085949cf6bb589816aa9184'
  file: EtherWithdraw.sol
  lines:
  - 59
  - 61
  has: receiver.transfer(address(this).balance);
  says: the owner can withdraw the whole ETH balance
  for:
  - evidence-2
- id: signer
  call: '0x1dfbb890e3751f24250c9dd331b6a12240bc2928'
  fn: signer()(address)
  is: '0xa6a43f14e83ea4c34407265848f2099460954888'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xa6a43f14e83ea4c34407265848f2099460954888'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: owner
  call: '0x1dfbb890e3751f24250c9dd331b6a12240bc2928'
  fn: owner()(address)
  is: '0x7ddfde7054739f3336debd4f73eb8ccc4c666faf'
  says: the owner that can call setSigner and withdraw
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x7ddfde7054739f3336debd4f73eb8ccc4c666faf'
  is: 41
  says: the owner account has sent 41 transactions
  for:
  - evidence-2
- id: active
  call: '0x1dfbb890e3751f24250c9dd331b6a12240bc2928'
  fn: active()(bool)
  is: true
  says: claims are switched on
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1dfbb890e3751f24250c9dd331b6a12240bc2928'
  is: 0
  says: the contract holds no ETH
  for:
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
- who: r-1dfbb890, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    it with setSigner; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validate (EtherWithdraw.sol:76) compares ecrecover with the stored signer, no ERC-1271; setSigner is onlyOwner (l.23) with a live code-less owner; active true, 0 ETH at block"
  claims: "6845745290d21c685cb69cec333526c1b6828ff7712e1271bd44b960ae45df3f"
related: []
---

## What happens

This contract pays ETH rewards to a caller who shows a signature of one stored signer key over the caller, amount and nonce. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. Claims are switched on, and the contract holds no ETH.

## Evidence

- [claimRewards](https://etherscan.io/address/0x20562d27198b52ac6085949cf6bb589816aa9184#code) recovers the signature with ecrecover and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x7ddfde7054739f3336debd4f73eb8ccc4c666faf) can replace the signer with setSigner and take the ETH out with withdraw.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation is EtherWithdraw. claimRewards (lines 27-57) requires active, an optional per-claim cap, an unused evidence hash, and _validate of keccak256(msg.sender, value, nonce, chainid). _validate (lines 63-77) requires a set signer and a 65-byte signature, adds 27 to the last byte, and compares ecrecover's result with the stored signer; there is no ERC-1271 path. On success it pays value to the caller with transfer. setSigner (line 23) and withdraw (line 59) are onlyOwner; the owner is an account with no code and 41 transactions. The proxy admin contract can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _validate has none (lines 63-77).
- Ruled out: a dead key or owner: the signer is set and has no code; the owner has no code and has sent 41 transactions.
- Ruled out: a rated issue: ecrecover is called with all gas, and nothing another party holds is checked later; the payout's 2,300-gas transfer goes to the claimant, not the signer.
- Ruled out: whose: the contract holds no ETH at the block, so whose money it pays out is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
