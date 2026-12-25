---
id: tonbridgev2-c9a50dc3-signer-key
format: 2
title: "TON bridge pays USDT on one registered signer's forgeable ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged signer key pays out the bridge's USDT; the owner can replace the code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"
  name: "TONBridgeV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5#code
  proxy_of: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1"
value:
  usd: 36
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on transfers."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  file: "contracts/TONBridgeV2.sol"
  line: 107
  has: "ECDSA.recover(ECDSA.toEthSignedMessageHash(msghash), sign.v, sign.r, sign.s)"
  says: "the signer is recovered with ECDSA and looked up in the registered signers"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "pay"
  source: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  file: "contracts/TONBridgeV2.sol"
  line: 124
  has: "_token_usdt.transfer(req.destination, req.amount - fee);"
  says: "swapToERC pays USDT after checkAllowed passes"
  for:
  - what
  - evidence-1
- id: "add"
  source: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  file: "contracts/TONBridgeV2.sol"
  line: 158
  has: "function addSigner(address signer) external onlyOwner {"
  says: "the owner registers a signer"
  for:
  - evidence-2
- id: "revoke"
  source: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  file: "contracts/TONBridgeV2.sol"
  line: 165
  has: "function revokeSigner(address signer) external onlyOwner {"
  says: "the owner revokes a signer"
  for:
  - evidence-2
- id: "owner-eoa"
  call: "0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"
  fn: "owner()(address)"
  is: "0xbd0Ad9B399FFe8afA2Df1e9a278901713b495AA1"
  says: "the owner at the block"
  for:
  - evidence-2
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"]
  is: "36200000"
  says: "the bridge holds 36.2 USDT"
  for:
  - whose
  - what
  - evidence-3
- id: "fee-balance"
  call: "0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"
  fn: "_feeBalance()(uint256)"
  is: "4250000"
  says: "4.25 USDT of it is accrued fees the owner can withdraw"
  for:
  - whose
  - notes
- id: "idle-usdt-early"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"]
  at: 24438999
  is: "36200000"
  says: "same USDT balance 2,000,000 blocks earlier"
  for:
  - notes
- id: "up-ok"
  call: "0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"
  data: "0x3659cfe6000000000000000000000000b721ed5149831d99bbcacd7c47ccfab6d24a5093"
  from: "0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1"
  is: "0x"
  says: "the owner, one account can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5"
  data: "0x3659cfe6000000000000000000000000b721ed5149831d99bbcacd7c47ccfab6d24a5093"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
- id: "limits"
  source: "0xb721ed5149831d99bbcacd7c47ccfab6d24a5093"
  file: "contracts/TONBridgeV2.sol"
  lines: [81, 85]
  has: "require(amount >= _minlimit, \"amount must be >= _minlimit\");"
  says: "swapToERC only bounds the amount from below and by a constant far above any balance"
  for:
  - notes
- id: "owner-key"
  code: "0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1"
  is: empty
  says: "the owner is one key account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkAllowed ECDSA-recovers one registered signer (TONBridgeV2.sol:107) and swapToERC pays the USDT; 4.25 of 36.2 USDT are fees; the owner key can upgrade"
  claims: "cc2f6bbf6322babbac828c90101dfde3e6d248aa1f413f31c05ba4b3f3016361"
related:
- tonbridgev2-c9a50dc3-rotate-signer-before-migrating
---

## What happens

This bridge pays USDT to a recipient when a signer its owner registered signs the transfer with ECDSA. A quantum attacker who derives one signer's key can sign transfers that pay out the USDT to any address.

## Evidence

- [swapToERC](https://etherscan.io/address/0xb721ed5149831d99bbcacd7c47ccfab6d24a5093#code) recovers one signature with ECDSA, looks the signer up and pays the USDT.
- The [owner](https://etherscan.io/address/0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1) registers and revokes signers, who still sign with ECDSA.
- The bridge holds [36.2 USDT](https://etherscan.io/address/0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5).

## Reviewer notes

### Mechanism

checkAllowed (lines 87-113) recovers the signer of the transfer hash with ECDSA.recover and looks it up in _signers; swapToERC then pays. One signature is enough. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb721ed5149831d99bbcacd7c47ccfab6d24a5093
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xbd0ad9b399ffe8afa2df1e9a278901713b495aa1
- the verified source of 0xb721ed5149831d99bbcacd7c47ccfab6d24a5093 can upgrade: _authorizeUpgrade in TONBridgeV2 does not always revert
- Sourcify for 0xc9a50dc3bcbef6a65d6c70f7f989125d7f38c0d5: verified, name ERC1967Proxy
- Sourcify for 0xb721ed5149831d99bbcacd7c47ccfab6d24a5093: verified, name TONBridgeV2
- value at block 26,700,000: 0.00 ETH + 1 priced token = $36
- Ruled out: an ERC-1271 path: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on swapToERC at the block: the amount limits, a registered signer's signature, an unused hash and enough USDT; no pause exists. The path is live.
- whose: of 36.2 USDT, 4.25 are the operator's accrued fees (12%), the rest backs users' bridged transfers, so both have a part.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards, the owner key and whose read; MEDIUM kept (step 3: the owner's upgrade).
