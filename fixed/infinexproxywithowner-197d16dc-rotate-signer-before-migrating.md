---
id: infinexproxywithowner-197d16dc-rotate-signer-before-migrating
format: 2
title: 'Infinex faucet: replace the claim signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x197d16dcfeaf745aafd3c0ba4709b067617208c8'
  name: InfinexProxyWithOwner
  project: infinex
  code: verified
  code_url: https://etherscan.io/address/0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2#code
  proxy_of: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  copies: 4
  family: 6da994e0a923ffd7f72eb8013c4afc02
  upgradeable: 'yes'
  admin: '0x6298551d56f825b3b6c3350d32129ffd3cfb198c'
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setClaimSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x197d16dcfeaf745aafd3c0ba4709b067617208c8'
  slot: '0x5a648c35a2f5512218b4683cf10e03f5b7c9dc7346e1bf77d304ae97f60f592b'
  is: '0x000000000000000000000000b22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  says: the proxy slot names the InfinexFaucet implementation 0xb22d7e66
  for:
  - proxy_of
- id: recover
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  line: 128
  has: if (recoverClaimSigner(_request, _claimSignature) != InfinexFaucetStorage._getClaimSigner()) revert InvalidSignature();
  says: claimEth reverts unless the recovered address is the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  lines:
  - 206
  - 207
  has: return ECDSA.recover(
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  line: 152
  has: '_request.recipientAddress.call{ value: _request.claimAmount }'
  says: a valid claim pays its ETH to the recipient
  for:
  - what
- id: setter
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  lines:
  - 161
  - 164
  has: function setClaimSigner(address _newClaimSigner) external onlyOwner
  says: the owner can store a new claim signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  line: 230
  has: function withdrawEthToOwner(uint256 _amount) external onlyOwner
  says: the faucet's ETH can be withdrawn by its owner
  for:
  - whose
- id: upgrade
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  line: 252
  has: function upgradeTo(address _newImplementation) external onlyOwner
  says: the owner can upgrade the faucet
  for:
  - upgradeable
- id: team
  source: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  file: src/infinex-faucet/InfinexFaucet.sol
  line: 32
  has: contract InfinexFaucet is IInfinexFaucet
  says: the verified code is Infinex's faucet
  for:
  - project
- id: owner
  call: '0x197d16dcfeaf745aafd3c0ba4709b067617208c8'
  fn: owner()(address)
  is: '0x6298551d56f825b3b6c3350d32129ffd3cfb198c'
  says: the owner at the block is 0x6298551d
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
  - whose
- id: owner-live
  nonce: '0x6298551d56f825b3b6c3350d32129ffd3cfb198c'
  min: 1712
  says: the owner has sent at least 1,712 transactions, so its key is live
  for:
  - action
  - evidence-2
  - upgradeable
- id: signer
  call: '0x197d16dcfeaf745aafd3c0ba4709b067617208c8'
  fn: getClaimSigner()(address)
  is: '0xf56de57c251257c05f83cce338a46bd5d3a3e506'
  says: the stored claim signer is 0xf56de57c
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf56de57c251257c05f83cce338a46bd5d3a3e506'
  is: empty
  says: the claim signer has no code, so its signatures count today
  for:
  - evidence-3
  - justification
- id: no-1271
  selector: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the faucet code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x197d16dcfeaf745aafd3c0ba4709b067617208c8'
  is: 5147952091774743
  says: the faucet holds about 0.0051 ETH
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-197d16dc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Infinex''s faucet (a proxy to the verified InfinexFaucet 0xb22d7e66): it pays ETH to a recipient
    only when ECDSA recovers the stored claim signer (no ERC-1271), and the owner, a live account (1,712 transactions),
    can replace it with setClaimSigner. A signer that takes real code stops claims until then: a migration notice
    (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. It holds about $9 of the operator''s.
    The richest other address on this code, 0xe5878d3a, gets a row added from this one. The refuter agreed. Read
    by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimEth (InfinexFaucet.sol:128) accepts only the stored signer via ECDSA.recover (206-222), no 1271; onlyOwner setClaimSigner (161) rotates it; owner live, signer has no code"
  claims: "dd5e20f1621ac774f32a3a1ff68eefe3c43add0650a3c6775ba82697a135cf1a"
related: []
---

## What happens

Infinex's faucet pays ETH to a recipient only when the stored claim signer has signed the claim with ECDSA. If that signer's account takes real code, every claim is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claimEth](https://etherscan.io/address/0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2#code) recovers the claim signature with ECDSA and refuses any signer but the stored one; it never asks that account.
- [setClaimSigner](https://etherscan.io/address/0xb22d7e66508d447b27446b79dbca21a1b0f3c9e2#code) replaces the signer; only the owner, [0x6298…198c](https://etherscan.io/address/0x6298551d56f825b3b6c3350d32129ffd3cfb198c), can call it.
- The signer at the block is [0xf56d…e506](https://etherscan.io/address/0xf56de57c251257c05f83cce338a46bd5d3a3e506), an account without code; the faucet holds about 0.005 ETH.

## Reviewer notes

### Mechanism

The address is an InfinexProxyWithOwner that delegates to InfinexFaucet at 0xb22d7e66 (Synthetix proxy slot 0x5a648c35...). claimEth (InfinexFaucet.sol, lines 122-154) checks amount, nonce, balance and expiry, then on line 128 compares recoverClaimSigner (lines 206-222: OpenZeppelin ECDSA.recover over an EIP-712 ClaimRequest) with the stored claim signer, and pays the recipient on line 152. Under EIP-8151 the recovery returns no address for an account with real code, so ECDSA.recover reverts and every claim fails; a delegated account still recovers. setClaimSigner (lines 161-165, onlyOwner) replaces the signer. The owner 0x6298551d is an account with an EIP-7702 delegation that has sent 1,712 or more transactions; onlyOwner compares msg.sender, so the owner's own migration does not affect it. withdrawEthToOwner (line 230) lets the owner take the faucet's ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a direct path for the same act: no function pays a recipient without the signer's signature; the owner can only withdraw to itself.
- Ruled out: an unused implementation: this address is the proxy, initialized, with a claim signer and ETH; the implementation's own owner() is itself and it is never used alone.
- Ruled out: a signature another party relies on later: each claim is checked and paid in the same call, within 300 seconds of its timestamp.
- Ruled out: Not on the card: the dossier shows no call in the 90 days to the block, and Blockscout's latest ClaimSuccessful event is at block 24,372,942 (2026-02-03); a log range that wide cannot be checked through the gateway, so the card does not call it dormant.
- Ruled out: A pending owner (0xe48a07ca, a Safe) was nominated and has not accepted; it changes nothing at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
