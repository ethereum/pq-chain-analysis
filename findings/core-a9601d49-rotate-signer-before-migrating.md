---
id: core-a9601d49-rotate-signer-before-migrating
format: 2
title: Sale's claim signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the claim signer moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  name: Core
  code: verified
  code_url: https://etherscan.io/address/0xa9601d4992e8df7cec75b2ac62101aebadb7efb7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new claim signer with setClaimSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  file: contracts/sale/Core.sol
  line: 342
  has: address recovered = hash.recover(v, r, s);
  says: claimWithSign recovers the signer of the claim hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  file: contracts/sale/Core.sol
  lines:
  - 344
  - 346
  has: if (recovered != claimSigner) {
  says: the claim reverts unless the recovered address is the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  file: contracts/sale/Core.sol
  lines:
  - 371
  - 375
  has: IERC20(token).safeTransfer(sender_, balance);
  says: a valid claim pays the referral code's accrued ETH or token balance to the caller
  for:
  - what
- id: signer
  storage: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  slot: '0x4'
  is: '0x000000000000000000000000c6e4ab68445bf104504f04fd2c7d057cb33c5992'
  says: the stored claim signer is set at the block
  for:
  - what
- id: signercode
  code: '0xc6e4ab68445bf104504f04fd2c7d057cb33c5992'
  is: empty
  says: the claim signer's account has no code at the block
  for:
  - what
- id: setter
  source: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  file: contracts/sale/Core.sol
  lines:
  - 248
  - 253
  has: function setClaimSigner(address claimSigner_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setClaimSigner replaces the claim signer and needs the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xbf63293d4638b44e6926ee326c3e3387b8e67fb6'
  is: 'true'
  says: the deployer holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xbf63293d4638b44e6926ee326c3e3387b8e67fb6'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - what
- id: adminlive
  nonce: '0xbf63293d4638b44e6926ee326c3e3387b8e67fb6'
  min: 24
  says: the admin account has sent transactions
  for:
  - action
  - evidence-2
  - what
- id: enabled
  call: '0xa9601d4992e8df7cec75b2ac62101aebadb7efb7'
  fn: isEnabled()(bool)
  is: 'true'
  says: the sale is enabled at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a9601d49, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): Core.claimWithSign pays referral rewards only on an ECDSA
    signature from the stored claimSigner (no code, nonce 0); the DEFAULT_ADMIN_ROLE holder replaces it with setClaimSigner,
    and can move ETH and ERC-20s out with recoverETH and recoverErc20 without a signature. whose left open (0.0008
    ETH). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim has a passing check: claimWithSign recovers with ECDSA and reverts unless the result equals the stored claimSigner (lines 342-344), and the default admin, a live account, can replace it with setClaimSigner. A PQ-17 notice at INFORMATIONAL."
  claims: "f9ec74be4919f4d7a625cdb77463c63e79df2bc372933aadb110c0c30a66c362"
related: []
---

## What happens

This sale contract pays referral rewards to a caller who presents a claim signed with ECDSA by one stored claim signer key. If that key's account moves to real code, claims fail until the admin installs a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claimWithSign](https://etherscan.io/address/0xa9601d4992e8df7cec75b2ac62101aebadb7efb7#code) recovers the claim signature with ECDSA and reverts unless it matches the stored claim signer.
- [setClaimSigner](https://etherscan.io/address/0xa9601d4992e8df7cec75b2ac62101aebadb7efb7#code) lets the default admin replace the claim signer; the deployer holds that role.

## Reviewer notes

### Mechanism

claimWithSign (Core.sol, lines 319-380) builds an EIP-712 hash of the assets, the referral code, the caller and a deadline, recovers it with OpenZeppelin ECDSA (line 342) and reverts with InvalidClaimSigner unless the result equals the stored claimSigner (line 344). It then pays the referral code's accrued ETH or token balances to the caller (lines 371-375). claimSigner sits in storage slot 4 and is an account with no code and nonce 0 at the block. setClaimSigner (lines 248-253) replaces it and needs DEFAULT_ADMIN_ROLE, which the deployer 0xbf63...7fb6, an account without code that has sent 24 transactions, holds at the block. The sale is enabled (isEnabled true) at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a claim signer with code: claimWithSign uses only ECDSA recover (line 342) and a plain address comparison (line 344).
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA, which uses Solidity's ecrecover with all available gas; the dossier lists no replays.
- Ruled out: a signature checked again after others relied on it: the claim is checked in the same call that pays it, and the referral balances are accrued by the sale module, not by the signature.
- Ruled out: a direct path: no function pays a referral balance without the claim signature, but the default admin can move ETH and any ERC-20 out with recoverETH and recoverErc20 (lines 407-414).
- Ruled out: the key unset or already a contract: slot 4 holds a non-zero address with no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
