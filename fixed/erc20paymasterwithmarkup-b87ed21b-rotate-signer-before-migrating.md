---
id: erc20paymasterwithmarkup-b87ed21b-rotate-signer-before-migrating
format: 2
title: USDC gas paymaster stops sponsoring if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  name: ERC20PaymasterWithMarkup
  code: verified
  code_url: https://etherscan.io/address/0x9480f74a1660df4af6643be34030092610769ad2#code
  proxy_of: '0x9480f74a1660df4af6643be34030092610769ad2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
value:
  usd: 2
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the verifying signer with setVerifyingSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9480f74a1660df4af6643be34030092610769ad2'
  file: contracts/paymaster/ERC20PaymasterWithMarkup.sol
  line: 242
  has: require(hash.recover(signature) == verifyingSigner, "Invalid signature");
  says: the backend approval is recovered with ECDSA and must equal the stored verifying signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x9480f74a1660df4af6643be34030092610769ad2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the recovery yields no address
  for:
  - what
- id: charge
  source: '0x9480f74a1660df4af6643be34030092610769ad2'
  file: contracts/paymaster/ERC20PaymasterWithMarkup.sol
  lines:
  - 364
  - 368
  has: token.safeTransferFrom(sender, address(this), totalCharge);
  says: postOp takes the gas cost plus markup in USDC from the sender and forwards the markup to the treasury
  for:
  - what
  - whose
- id: withdraw
  source: '0x9480f74a1660df4af6643be34030092610769ad2'
  file: contracts/paymaster/ERC20PaymasterWithMarkup.sol
  line: 496
  has: function withdrawToken(address to, uint256 amount) external onlyOwner {
  says: the USDC the paymaster collects is withdrawn by the owner
  for:
  - whose
- id: rotate
  source: '0x9480f74a1660df4af6643be34030092610769ad2'
  file: contracts/paymaster/ERC20PaymasterWithMarkup.sol
  lines:
  - 409
  - 412
  has: verifyingSigner = _newSigner;
  says: setVerifyingSigner, onlyOwner, replaces the verifying signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  fn: owner()(address)
  is: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  fn: verifyingSigner()(address)
  is: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  says: the verifying signer at the block is the owner's account
  for:
  - action
  - evidence-2
  - justification
- id: signerdel
  code: '0x95746bc44c544853547c5e4da6999bdd05ce4139'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code, so its signatures still recover
  for:
  - what
- id: ep
  call: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the paymaster is initialized with the EntryPoint v0.7
  for:
  - notes
- id: deposit
  call: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  fn: getDeposit()(uint256)
  is: '5208355925306186'
  says: the paymaster's deposit at the EntryPoint, about 0.0052 ETH
  for:
  - notes
- id: price
  call: '0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355'
  fn: lastPriceUpdate()(uint256)
  is: '1793139695'
  says: the USDC price was last set at 2026-10-27 22:21 UTC
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x95746bc44c544853547c5e4da6999bdd05ce4139"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xb87ed21b5e9ff8899fa7d46c29832aca7eeb4355"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b87ed21b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The proxy 0xb87ed21b runs ERC20PaymasterWithMarkup (implementation 0x9480f74a,
    added as a row in this lane), a USDC gas paymaster that accepts only operations whose recovered ECDSA signer
    equals its stored verifying signer (line 242; zero recovery reverts, no ERC-1271); signer and owner are the
    same live account 0x95746bc4 (1,632 transactions, an EIP-7702 delegation that still recovers), which can call
    setVerifyingSigner first: PQ-17 migration notice, INFORMATIONAL. The 1.544 USDC is the operator''s gas reimbursement.
    No project slug. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 242 requires ECDSA recover == verifyingSigner; setVerifyingSigner (409-414, onlyOwner) rotates it; owner and signer both 0x95746bc4 (7702 delegation) on node"
  claims: "69b11cf1a88a69465024a1d924770baa83393a50e9ac0972f7b776fcdf01d1a6"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "35e500665401c093c1930345198444d27c9b38848b5f9d1211af2d6427ddda24"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "9a0b085500b24b67c09830e891ef93763629b560407963758fcfe24c5105931e"
related: []
---

## What happens

This paymaster pays gas for operations in exchange for USDC, but only operations its stored verifying signer approved with an ECDSA signature. If that signer's account takes real code, sponsoring stops until the owner sets a new signer by a direct call.

## Evidence

- The [verified source](https://etherscan.io/address/0x9480f74a1660df4af6643be34030092610769ad2#code) requires the recovered address to equal the stored verifying signer.
- [setVerifyingSigner](https://etherscan.io/address/0x9480f74a1660df4af6643be34030092610769ad2#code) lets the [owner](https://etherscan.io/address/0x95746bc44c544853547c5e4da6999bdd05ce4139), the same account as the signer, replace it.

## Reviewer notes

### Mechanism

The EntryPoint v0.7 calls validatePaymasterUserOp, which checks a target and selector whitelist, then _verifySignature (lines 228-243): the backend signature in paymasterAndData is recovered with OpenZeppelin ECDSA.recover over the sender, its nonces, callData and validity window, and must equal verifyingSigner. ECDSA.recover reverts when the recovery returns nothing, so under EIP-8151 a signer with real code makes every validation revert. postOp then charges the sender USDC for gas plus a markup sent to the treasury. setVerifyingSigner (lines 409-414, onlyOwner) replaces the signer; the owner is the same account, 0x95746bc4, which holds an EIP-7702 delegation at the block. The owner can also upgrade the implementation (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second check for a signer with code: _verifySignature compares only the ECDSA recovery with verifyingSigner (line 242).
- Ruled out: a gas limit fixed in code: the recovery goes through OpenZeppelin ECDSA with all gas forwarded, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused address: the proxy is initialized with the EntryPoint v0.7, holds an EntryPoint deposit of about 0.0052 ETH, and the owner last updated its USDC price on 2026-10-27.
- Covered: the owner 0x9574…4139 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
