---
id: uni20-6e435872-fixed-signer
format: 2
title: Claims stop for users if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work while the signer stays an EOA; if its account takes real code they stop, and the signer
  cannot be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  name: UNI20
  code: verified
  code_url: https://etherscan.io/address/0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account as an EOA while claims are open; replacing this fixed signer needs a new deployment.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/verify.sol
  line: 25
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signer-const
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 32
  has: address public constant signer = address(0x211b9f667ED28963FefE7B54d58Bd806F1F17489);
  says: the signer is a constant address fixed in the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-signer
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 75
  has: require(recover(ethSignedMessageHash, sig) == signer, "invalid sig");
  says: the recovered address must equal the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: bind
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 73
  has: bytes32 msgHash = keccak256(abi.encodePacked(msg.sender, tokenId));
  says: the signed message includes the caller's address and token IDs
  for:
  - evidence-2
  - what
- id: gate
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 79
  has: require(tx.origin == msg.sender, "Contracts are not allowed");
  says: claim is callable only by the transaction's sender
  for:
  - evidence-2
  - what
- id: mint
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  lines:
  - 85
  - 86
  has: uint256 amt = 1000; _mint(msg.sender, id, amt);
  says: a passing claim mints tokens to the caller
  for:
  - evidence-2
  - what
- id: cap
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 88
  has: require(_totalSupply < maxSupply, "Exceeded max supply");
  says: claim requires total supply below the maximum
  for:
  - action
  - evidence-3
  - what
- id: supply
  call: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  fn: totalSupply()(uint256)
  is: 2911000
  says: 2,911,000 tokens are minted
  for:
  - action
  - evidence-3
  - what
- id: max-supply
  call: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  fn: maxSupply()(uint64)
  is: 21000000
  says: the maximum supply is 21,000,000
  for:
  - action
  - evidence-3
  - what
- id: unclaimed
  call: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  fn: ownerOf(uint256)(address)
  args:
  - 20999
  reverts_with: 'ERC721: invalid token ID'
  says: token ID 20999 is not owned
  for:
  - evidence-3
- id: signer-eoa
  code: '0x211b9f667ed28963fefe7b54d58bd806f1f17489'
  is: empty
  says: the signer account has no code
  for:
  - action
  - justification
- id: owner-guard
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 83
  has: require(_owners[id] == address(0), "Claimed");
  says: claim rejects an already owned token ID
  for:
  - notes
- id: toft
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  lines:
  - 347
  - 350
  has: require(!nft2ft && proxy == msg.sender, "Has done");
  says: toFT switches to ERC-20 mode and only the proxy (the signer address) can call it
  for:
  - notes
- id: verify-call
  source: '0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923'
  file: src/Inscription.sol
  line: 80
  has: verify(tokenId, sig);
  says: claim calls verify
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e435872, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: UNI20: claim (src/Inscription.sol 78-89) requires tx.origin == msg.sender (line 79), then verify
    (72-76) hashes keccak256(abi.encodePacked(msg.sender, tokenId)) (73) with the signed-message prefix (74) and
    requires recover(...) == signer (75); recover (src/verify.sol 23-26) calls ecrecover (25). signer is the constant
    0x211b9f667ED28963FefE7B54d58Bd806F1F17489 (Inscription.sol line 32); no function writes it. On success each
    unowned token ID is minted to msg.sender with 1000 (83-86) while _totalSupply < maxSupply (88). At the block
    totalSupply is 2,911,000 of maxSupply 21,000,000, token 20999 is unowned, and the signer has no code and nonce
    7. Only the sender can call claim (tx.origin == msg.sender) and the hash binds msg.sender, so the user sends
    the claim and the signer''s account cannot run first to vouch: PQ-17 INFORMATIONAL migration notice, impact
    liveness, unfixed no-vouch under the lead''s interim on #209. Fix: keep the signer''s account as an EOA while
    claims are open; replacing it needs a new deployment. Refuter r-6e435872 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers the constant signer over msg.sender and tokenIds; tx.origin == msg.sender makes the user the only sender, so no-vouch; no setter or ERC-1271; claims open; no other card covers it."
  claims: "b41aaa4f64867b7ed63cc9d58f50309e9835d41f51edfaec43c22267b0167822"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Users submit the signature and lose their claims; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "7933e056c635ab363e667cf809afe409218d74eec4727228fb0a98f939766775"
related: []
---

## What happens

Claim mints tokens when an ECDSA signature over the caller and token IDs recovers the signer; claims are open. The signer cannot be replaced. If its account takes real code, recovery returns nothing and users lose their claims, warm or not; the signer does not lose and cannot vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923#code) recovers the signature with ecrecover and requires it to equal the fixed signer.
- The [claim](https://etherscan.io/address/0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923#code) binds the signature to the caller, requires the caller to be the sender, and mints to them.
- 2,911,000 of 21,000,000 tokens are minted and token ID 20999 is unclaimed, so claims remain open ([source](https://etherscan.io/address/0x6e435872f7a40d0ddedb7a632be7b8eda9bb0923#code)).

## Reviewer notes

### Mechanism

`claim` (src/Inscription.sol lines 78-89) requires `tx.origin == msg.sender` (line 79), then calls `verify` (lines 72-76): `msgHash = keccak256(abi.encodePacked(msg.sender, tokenId))` (line 73), prefixed with the signed-message header (line 74), and requires `recover(ethSignedMessageHash, sig) == signer` (line 75). `recover` (src/verify.sol lines 23-26) splits the 65-byte signature and calls `ecrecover` (line 25). The signer is the constant address 0x211b9f667ED28963FefE7B54d58Bd806F1F17489 (Inscription.sol line 32); no function writes it. On success, each token ID not already owned (line 83) is minted to `msg.sender` with amount 1000 (lines 85-86), with `_totalSupply < maxSupply` (line 88). At the block: `totalSupply()` is 2,911,000, `maxSupply()` is 21,000,000, token ID 20999 is unowned (`ownerOf` reverts), and the signer has no code. Under EIP-8151 `ecrecover` returns nothing when the recovered account has real code, so `recover(...) == signer` fails. `unfixed: third-party`: the user claiming loses the tokens and the signer does not lose; only the transaction sender can call `claim` (line 79) and the signed hash binds `msg.sender` (line 73), so the user sends the claim and the signer's account cannot run first in that transaction to vouch; warming does not change that.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 or second signature path: `claim` is the only caller of `verify` (Inscription.sol line 80), which compares `ecrecover`'s result with the constant signer (verify.sol line 25; Inscription.sol line 75); the other `VerifySig.verify(address,string,bytes)` in verify.sol is internal and uncalled.
- Ruled out: No function replaces the signer: `signer` is `constant` (Inscription.sol line 32); the verified source has no owner, admin or setter, and the only other use of `signer` is the comparison at line 75.
- Ruled out: Path is live at the block, not closed: totalSupply 2,911,000 is below maxSupply 21,000,000 (line 88), token ID 20999 is unowned (ownerOf reverts), and claim has no pause, window or end flag. `toFT()` only sets nft2ft to true and is callable only by `proxy`, the same signer address (lines 347-350); claim does not check nft2ft.
- Ruled out: The signer cannot send a user's claim: the signed hash includes `msg.sender` (line 73) and `claim` requires `tx.origin == msg.sender` (line 79), so a transaction from the signer would only claim for the signer.
- Ruled out: the interim `no-vouch` reading: the user claiming loses the tokens and the signer does not lose, so `third-party` holds under PQ-17's owner rulings (#3442, #3437; lead on #4368).
- Ruled out: The signer is an EOA at the block (no code, nonce 7), so the claim path works today; a warm signer would only change gas, not the empty recovery after real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
