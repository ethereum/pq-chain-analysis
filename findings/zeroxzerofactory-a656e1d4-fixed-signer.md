---
id: zeroxzerofactory-a656e1d4-fixed-signer
format: 2
title: Whitelist presale mints stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed signer's account takes real code, buyers lose presale mints; they cannot make it vouch
  or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  name: ZeroXZeroFactory
  code: verified
  code_url: https://etherscan.io/address/0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
value:
  usd: 36
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new sale with a replaceable signer before the signer's account takes real code.
evidence_level: source
checks:
- id: signer-decl
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 23
  has: address public signerAddress = 0x82078e077526409D7057d533bD9eb722ea8Da2F2;
  says: signerAddress is initialized once at deployment; no direct call replaces it
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: signer-getter
  call: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  fn: signerAddress()(address)
  is: '0x82078e077526409d7057d533bd9eb722ea8da2f2'
  says: the stored signerAddress is 0x82078e07
  for:
  - justification
  - what
- id: signer-code
  code: '0x82078e077526409d7057d533bd9eb722ea8da2f2'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-live
  nonce: '0x82078e077526409d7057d533bd9eb722ea8da2f2'
  min: 1
  says: the signer account has sent transactions and is live
  for:
  - notes
- id: presale-fn
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 112
  has: function presale(
  says: presale is the signed whitelist entry point the buyer sends
  for:
  - justification
  - notes
  - what
- id: is-authorized
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 138
  has: function isAuthorized(
  says: isAuthorized checks the whitelist signature
  for:
  - what
- id: recover
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 146
  has: return _signerAddress == ethSignedHash.recover(signature);
  says: the signature is recovered with ECDSA and compared with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 124
  has: signerAddress
  says: presale passes the stored signerAddress to isAuthorized
  for:
  - evidence-1
  - justification
  - what
- id: presale-active
  call: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  fn: presaleActive()(bool)
  is: false
  says: the presale is inactive at the block
  for:
  - evidence-2
  - what
- id: set-presale
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 92
  has: function setPresaleActive(bool val) public onlyOwner {
  says: the owner can reopen the presale with setPresaleActive
  for:
  - action
  - evidence-2
  - what
- id: sale-active
  call: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  fn: saleActive()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - evidence-2
  - what
- id: sale-buy
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 149
  has: function buy(uint qty) external payable {
  says: the public sale buy needs no signature
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - whose
- id: withdraw
  source: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  file: contracts/ZeroXZeroFactory.sol
  line: 196
  has: function withdraw() external onlyOwner {
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH at the block
  for:
  - whose
- id: no-1271
  selector: '0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a656e1d4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified ZeroXZeroFactory 0xa656e1d4, not a proxy, no upgrade. signerAddress is a storage variable
    initialized once to 0x82078e07 (ZeroXZeroFactory.sol 23) and no function in the source assigns it again; presale
    (112-136) checks an unused ticket and isAuthorized (138-147): keccak256(ticket,sender).toEthSignedMessageHash().recover(signature)
    == signerAddress via OpenZeppelin ECDSA only, no ERC-1271. At the block presaleActive is false but the live
    owner 0x74ad7279 (nonce 163) can setPresaleActive(true); saleActive is true and the unsigned buy (149) works.
    Signer has no code and nonce 10; buyers submit the whitelist signature, so unfixed: third-party. PQ-17 INFORMATIONAL
    migration notice, liveness: presale reverts if the signer takes real code; the contract holds 0.02 ETH of sale
    proceeds, whose operator (owner can withdraw). Refuter r-a656e1d4 agreed; no correction. Draft written by the
    reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show signerAddress set once, ECDSA-only whitelist recovery, and the owner-reopenable inactive presale; PQ-17 fits and no duplicate."
  claims: "2d2f573db570c9534a6cceb0401693caac46a7746f14f19e8a69ba2379c6e775"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZeroXZeroFactory.sol:23 sets signerAddress once at deployment and isAuthorized (line 146) compares its ECDSA signature; buyers lose the presale mint, the signer does not, and no direct call replaces it."
  claims: "72c450dc8f85ca8d45158397558f6500bf03573c8fbdaa351c773c35ee15f9bb"
related: []
---

## What happens

ZeroXZeroFactory's presale needs a ticket and signerAddress 0x82078E07's ECDSA signature, never asking it. The owner can reopen it. If the signer takes real code, buyers lose the mint; it does not, they cannot make it vouch, and no direct call replaces it. The public sale buy stays unsigned.

## Evidence

- [ZeroXZeroFactory.sol](https://etherscan.io/address/0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f#code) sets signerAddress once at deployment and presale recovers each whitelist signature against it with ECDSA.
- [The sale](https://etherscan.io/address/0xa656e1d41d7704c01ac2a78f2fc80c2dbefc9c8f#code) has presaleActive false and saleActive true at the block; the owner can reopen the presale, and buy needs no signature.

## Reviewer notes

### Mechanism

ZeroXZeroFactory is not a proxy and has no upgrade selector. signerAddress is a public storage variable initialized at deployment to 0x82078e077526409D7057d533bD9eb722ea8Da2F2 (ZeroXZeroFactory.sol 23); no function in the source assigns it again. presale (112-136) requires an unused ticket, then isAuthorized (138-147): keccak256(abi.encodePacked(ticket, msg.sender)).toEthSignedMessageHash().recover(signature) must equal signerAddress, using OpenZeppelin ECDSA (ecrecover) only. It then checks presaleActive, maxTx, presalePrice and mintSupply, mints, and marks the ticket used. No ERC-1271 path. At the block presaleActive is false, saleActive is true and the unsigned buy (149-157) mints at price; the owner 0x74ad7279 (live EOA, nonce 163) can setPresaleActive(true) (92-94) to reopen the presale. The signer 0x82078e07 has no code and nonce 10. The contract holds 0.02 ETH; the owner can withdraw it through withdrawTeam (190) or withdraw (196). Amended text: the buyer submits the whitelist signature and loses the presale mint when the signer's account takes real code; the signer does not lose and the buyer cannot make it vouch. signerAddress is set once at deployment and no function assigns it again: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source has no isValidSignature path; OpenZeppelin ECDSA.recover is the only check.
- Ruled out: A signer setter or direct call replacing the signer: signerAddress is initialized once and no function assigns it again in the verified source.
- Ruled out: A direct unsigned presale path: presale always calls isAuthorized before minting; buy is a separate public sale.
- Ruled out: The path is dormant but reopenable: presaleActive is false at the block, but the live owner can setPresaleActive(true).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the buyer submits the whitelist signature and loses the presale mint; signerAddress is set once and no direct call replaces it.
