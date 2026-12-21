---
id: imdfrensstrategy-0000198c-signer-upgrade-only
format: 2
title: Treasury NFT releases stop if the co-signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the co-signer's account takes real code; the key is fixed in code, so only an upgrade
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  name: IMDFrensStrategy
  code: verified
  code_url: https://etherscan.io/address/0xc1fb22eae876ab8df30208caeeffd76f014424e8#code
  proxy_of: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
value:
  usd: 316
  basis: held
activity:
  txs_90d: 1175
impact: liveness
action: Upgrade through the timelock to a new co-signer key before the current co-signer's account takes real code.
evidence_level: source
checks:
- id: release
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: src/strategies/IMDReleaseStrategy.sol
  lines:
  - 63
  - 80
  has: if (!_cosigned(releaseDigest(nft, tokenIds, deadline), cosignature)) revert BadCosignature();
  says: release needs TEAM as caller and the co-signer's signature, then transfers the named NFTs to TEAM
  for:
  - evidence-1
  - what
- id: cosigned
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: src/strategies/IMDReleaseStrategy.sol
  lines:
  - 88
  - 91
  has: return err == ECDSA.RecoverError.NoError && signer == COSIGNER;
  says: the signature is recovered with ECDSA only and must equal COSIGNER
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: src/strategies/IMDReleaseStrategy.sol
  line: 30
  has: address public immutable COSIGNER;
  says: COSIGNER is an immutable of the implementation's code
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 207
  - 209
  has: ) internal override onlyOwner {
  says: only the owner can upgrade the implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: relsel
  selector: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  fn: release(address,uint256[],uint256,bytes)
  says: the deployed implementation has release
  for:
  - evidence-1
  - what
- id: cosigner
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: COSIGNER()(address)
  is: '0xf61be4137896400ec4ac3ea497651b9ba500d480'
  says: the co-signer key is 0xf61b...d480
  for:
  - evidence-2
  - justification
  - what
- id: cosignercode
  code: '0xf61be4137896400ec4ac3ea497651b9ba500d480'
  is: empty
  says: the co-signer has no code at the block
  for:
  - evidence-2
  - justification
- id: team
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: TEAM()(address)
  is: '0x35da9c0303507ddf708e87f2568eddf12c47a059'
  says: the team wallet is 0x35da...a059
  for:
  - evidence-3
  - what
- id: teamcode
  nonce: '0x35da9c0303507ddf708e87f2568eddf12c47a059'
  is: 191
  says: 'the team wallet has sent 191 transactions: a live key'
  for:
  - evidence-3
- id: owner
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: owner()(address)
  is: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
  says: the owner is the timelock 0xbd3e...a29d
  for:
  - action
  - evidence-3
  - what
- id: delay
  call: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the timelock delay is two days
  for:
  - action
  - evidence-3
  - what
- id: proposer
  call: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x35da9c0303507ddf708e87f2568eddf12c47a059'
  is: true
  says: the team wallet holds the timelock's proposer role
  for:
  - action
  - evidence-3
- id: executor
  call: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x35da9c0303507ddf708e87f2568eddf12c47a059'
  is: true
  says: the team wallet holds the timelock's executor role
  for:
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0000198c, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''The treasury sends its NFTs to the team wallet only on a call from that wallet carrying
    an ECDSA signature'' is false for its identity.md NFTs: TEAM is the listing manager and can list one at its
    floor and buy it with sellTargetNFT, and the owner timelock can list any at any price, with no signature. Write
    instead: ''Its release call hands the treasury''s NFTs to the team wallet for free only when that wallet sends
    it with an ECDSA signature from a co-signer key fixed in the code; the Work (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IMDFrensStrategy: release() hands the treasury''s NFTs to TEAM free only with an ECDSA signature
    of the immutable COSIGNER (no ERC-1271); the 90 Worker Frens have no other exit, so not the automation ruling;
    the 2-day timelock owner can upgrade to a new key. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s what-1 fix
    (identity.md NFTs can be bought) applied by the reader; resubmitted ACCEPTED. Its token permit is added as its
    own row.'
related: []
---

## What happens

Its release hands the treasury's NFTs to the team wallet free only when that wallet sends an ECDSA signature of a co-signer fixed in code; Worker Frens leave no other way. If the co-signer's account takes real code, releases stop until the timelock upgrades to a new key; a delegation works.

## Evidence

- [release](https://etherscan.io/address/0xc1fb22eae876ab8df30208caeeffd76f014424e8#code) needs the team wallet as caller and a signature that ECDSA recovers to COSIGNER, an immutable.
- The co-signer [0xf61b...d480](https://etherscan.io/address/0xf61be4137896400ec4ac3ea497651b9ba500d480) has no code today: it can still sign.
- Upgrades need the owner, a [timelock](https://etherscan.io/address/0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d) with a two-day delay whose proposer and executor is the team wallet.

## Reviewer notes

### Mechanism

The proxy (ERC-1967) runs IMDFrensStrategy (VERSION 6), which inherits IMDReleaseStrategy. release(nft, tokenIds, deadline, cosignature) (IMDReleaseStrategy.sol 63-83) requires msg.sender == TEAM, a deadline at most one day out, and _cosigned(releaseDigest(...)) (lines 88-91): OpenZeppelin ECDSA.tryRecover, true only when the recovered address equals COSIGNER. TEAM and COSIGNER are immutables of the implementation, set in its constructor (lines 28-30, 50-54); no function writes them. The contract then transfers each named NFT it owns to TEAM. There is no ERC-1271 or code-size branch, so a co-signer that takes an EIP-7702 delegation still signs, while one with real code recovers nothing under EIP-8151. The only way to change COSIGNER is an upgrade: _authorizeUpgrade (BaseStrategy.sol 207-216) is onlyOwner, and owner() is the timelock 0xbd3e...a29d (getMinDelay 172,800 s) whose PROPOSER_ROLE and EXECUTOR_ROLE are held by TEAM 0x35da...a059, an account with no code and nonce 191. COSIGNER 0xf61b...d480 has no code and nonce 0 (it signs off chain, so a zero nonce does not mean unused).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the co-signer: COSIGNER is an immutable (line 30), set only in the constructor (line 53); no function writes it.
- Ruled out: an owner route to move treasury NFTs directly: sweepToken refuses the collection (IMDSeatStrategy.sol 211-214) and no owner function transfers NFTs; selling a listed NFT is a buyer's act after a listing change, so the release key gates an act nobody can do directly.
- Ruled out: an ERC-1271 path for a co-signer with code: _cosigned uses ECDSA.tryRecover only (lines 88-91).
- Ruled out: a dead admin: the timelock's proposer and executor TEAM is an account with no code and nonce 191; an open executor role is not set (hasRole(EXECUTOR_ROLE, 0x0) is false).
- Ruled out: the key already unset or code: COSIGNER is 0xf61b...d480, no code at the block.
- Ruled out: breaks by itself: the recovery forwards all but 1/64 of the gas, no fixed gas amount; no replays are listed for this code.
- Ruled out: the token's own permit (Solady ERC20, owner named in the call) is a signed shortcut beside approve, another issue; this card covers only the co-signer check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
