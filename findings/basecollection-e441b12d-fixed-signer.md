---
id: basecollection-e441b12d-fixed-signer
format: 2
title: NFT allowlist mint stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  name: BaseCollection
  code: verified
  code_url: https://etherscan.io/address/0xe441b12de96b1d78cbca08f9026d78f716b39b0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc6b752684883d75ccd48e1f1ae9ab43e59d8dc3'
value:
  usd: 476
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code; the signer is set once, so a new signer needs a new contract.
evidence_level: source
checks:
- id: recover
  source: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  file: contracts/BaseCollection.sol
  line: 74
  has: return hash.recover(signature) == root;
  says: the signature is recovered with ECDSA and must equal the stored root
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: gate
  source: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  file: contracts/BaseCollection.sol
  line: 64
  has: require(isValidSignature(msgHash, _signature), "Not authorized to mint");
  says: a mint needs the root's signature
  for:
  - justification
  - notes
  - what
- id: price
  source: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  file: contracts/BaseCollection.sol
  lines:
  - 50
  - 53
  has: require(msg.value == price, "Price not correct");
  says: a mint pays the price
  for:
  - justification
  - notes
  - what
- id: once
  source: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  file: contracts/BaseCollection.sol
  lines:
  - 36
  - 40
  has: require(!initialized, "only initialized once");
  says: initialize, the only writer of root, runs once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initset
  storage: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  slot: 11
  is: '0x000000000000000000000001bd9a9ad5223a6bda6ba8027a7cdd305141258418'
  says: initialized is set and root is 0xbd9a...8418
  for:
  - action
  - what
- id: root
  call: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  fn: root()(address)
  is: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  says: the stored signer
  for:
  - evidence-2
- id: rootcode
  code: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: reserve
  storage: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  slot: 10
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: devReserve is 0, so the owner cannot mint without a signature
  for:
  - what
- id: supply
  call: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  fn: totalSupply()(uint256)
  is: 656
  says: 656 tokens are minted
  for:
  - notes
- id: size
  bytecode: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  has: 7f00000000000000000000000000000000000000000000000000000000000007c4
  says: the immutable collection size 1,988 is in the runtime code
  for:
  - notes
- id: withdraw
  source: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  file: contracts/BaseCollection.sol
  lines:
  - 95
  - 104
  has: '(sent, data) = feeCollector.call{value: balance}("");'
  says: the ETH held is mint proceeds paid out to the owner and the fee collector
  for:
  - whose
- id: mint-tx
  tx: '0xd8b581222f64aa14643b56f770b742a01e0458c3bd01dca3e385f58e849cd28b'
  to: '0xe441b12de96b1d78cbca08f9026d78f716b39b0d'
  ok: true
  says: a paid, signed mint succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0xe441b12de96b1d78cbca08f9026d78f716b39b0d"
  file: "contracts/BaseCollection.sol"
  line: 53
  has: "_verifyAndMint(_signature, msg.sender);"
  says: "mint acts for its sender: the buyer sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e441b12d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BaseCollection NFT: the signed mint accepts only root, set once by initialize (already run) with
    no setter; ownership transfer does not change it. Moved from rotate-signer-before-migrating to fixed-signer
    (PQ-17), INFORMATIONAL. The mint is open (656 of 1,988). The old note that the owner can hand the signer over
    was wrong. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (BaseCollection.sol:74) requires recover == root; root is written only in once-only initialize (36-44); slot 11 initialized; devReserve 0, supply 656 < 1,988; mint tx paid 0.088 ETH and succeeded"
  claims: "9685bd6d80793939bd0e1568bc0e9d56f4432ec8a2a37d74affebcad8e38808d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the mint; root is written once in initialize; they cannot make the key vouch"
  claims: "8260013374d327ca6328006941af188255f3aaa1d07b9054b71c05903481d9d8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "a6da4bf1be1af7ad2b029d031d6e1d1abc71ee0128193a112882aa96cb700cf0"
related: []
---

## What happens

This NFT collection mints only to buyers who pay the price and show a signature from one stored signer key, recovered with ECDSA. The key was set once and nothing changes it. If its account takes real code, buyers lose the mint and cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe441b12de96b1d78cbca08f9026d78f716b39b0d#code) accepts a mint only if the recovered address equals the stored root, which initialize sets once.
- [A mint](https://etherscan.io/tx/0xd8b581222f64aa14643b56f770b742a01e0458c3bd01dca3e385f58e849cd28b) paid the price with a signature from that key.

## Reviewer notes

### Mechanism

mint and mintFor (lines 50-60) require msg.value == price (0.088 ETH) and totalSupply + devReserve < collectionSize, then _verifyAndMint (62-68) hashes (account, name()) and requires isValidSignature, which returns hash.recover(signature) == root (line 74, OpenZeppelin ECDSA, which calls ecrecover). root is written only in initialize (36-44), guarded by the initialized flag; storage slot 11 holds initialized = 1 and root 0xbd9a...8418. No other function writes root and the contract is not a proxy. At the block 656 tokens are minted, devReserve (slot 10) is 0 and collectionSize is the immutable 0x7c4 = 1,988 (PUSH32 in the runtime code), so the signed mint is still open. devMint (78-93) needs batchTotal <= devReserve, which is 0, so the owner cannot mint either. The root account has no code and nonce 0 at the block: it signs off chain only and is presumed live. Recoveries of 2022 returned only this root. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature here is the contract's own ECDSA check (line 74), it never calls the signer.
- Ruled out: a setter for root: Ownable's transferOwnership and renounceOwnership change the owner, not root; initialize reverts after the first call (line 37) and slot 11 shows it was called.
- Ruled out: a closed sale: 656 of 1,988 tokens are minted and devReserve is 0, so the signed mint stays open.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (OpenZeppelin ECDSA), no gas constant; the dossier lists no replays.
- Ruled out: withdraw (lines 95-104) sends 1 ETH to the owner before the rest to the fee collector, so it reverts while the balance is below 1 ETH; this does not depend on EIP-8151 and moves nothing to anyone else.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: a `who-sends` check added, as the reader of #4932 asked (#4903).
