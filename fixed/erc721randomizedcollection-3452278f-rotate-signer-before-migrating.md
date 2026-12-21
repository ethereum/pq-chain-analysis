---
id: erc721randomizedcollection-3452278f-rotate-signer-before-migrating
format: 2
title: Second Self mint signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code, and the owner can replace the alternate signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  name: ERC721RandomizedCollection
  code: verified
  code_url: https://etherscan.io/address/0x77f23779cfb1c30be694f6664ce425d95c17049a#code
  proxy_of: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  copies: 4
  family: 2964943e375a08bd64cf7375e9966ad2
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Keep the alternate signer''s account free of real code: the proxy''s upgrade needs its signature and cannot
  replace it.'
evidence_level: source
checks:
- id: recover-mint
  source: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  file: contracts/erc_randomized.sol
  lines:
  - 1897
  - 1898
  has: address signer = hash.recover(signature);
  says: mint recovers the signer with ECDSA and checks it with _checkValidSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover-allow
  source: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  file: contracts/erc_randomized.sol
  lines:
  - 1844
  - 1845
  has: address signer = hash.recover(signature);
  says: mintAllow recovers the signer with ECDSA and checks it with _checkValidSigner
  for:
  - evidence-1
  - what
- id: valid-signer
  source: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  file: contracts/erc_randomized.sol
  line: 1584
  has: require(signer == owner() || signer == alternateSignerAddress, "Not valid signer.");
  says: only the owner or the stored alternate signer is accepted
  for:
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  file: contracts/erc_randomized.sol
  lines:
  - 1252
  - 1254
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error, so the mint reverts
  for:
  - what
- id: setter
  source: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  file: contracts/erc_randomized.sol
  lines:
  - 1418
  - 1419
  has: alternateSignerAddress = alt;
  says: setAltSigner, callable by the owner only, replaces the alternate signer
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77f23779cfb1c30be694f6664ce425d95c17049a'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  fn: owner()(address)
  is: '0xca68ba6328cc29d022b2b30a3b4f9d1db4b55fff'
  says: the owner at the block
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xca68ba6328cc29d022b2b30a3b4f9d1db4b55fff'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
  - justification
  - upgradeable
- id: owner-nonce
  nonce: '0xca68ba6328cc29d022b2b30a3b4f9d1db4b55fff'
  min: 313
  says: the owner has sent at least 313 transactions
  for:
  - evidence-2
- id: alt
  call: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  fn: alternateSignerAddress()(address)
  is: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  says: the alternate signer at the block
  for:
  - action
  - evidence-3
  - what
- id: alt-code
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the alternate signer's account has no code
  for:
  - action
  - evidence-3
  - upgradeable
- id: minted
  call: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has been minted at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3452278f826ed556283b190acd00cd4e274e4a75'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: upgrade-sender
  source: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  file: SecondSelf.sol
  line: 479
  has: require(msg.sender == 0xca68BA6328Cc29D022B2b30A3B4f9d1Db4B55FfF);
  says: upgradeTo must be sent by the owner's account
  for:
  - action
  - upgradeable
  - what
- id: upgrade-key
  source: '0x3452278f826ed556283b190acd00cd4e274e4a75'
  file: SecondSelf.sol
  lines:
  - 483
  - 485
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: upgradeTo also needs a signature by a key fixed in the proxy's code, then replaces the implementation
  for:
  - action
  - upgradeable
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3452278f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: 0x1BAA… is also the upgrade key fixed in the proxy''s code, which setAltSigner cannot
    replace; the card should say its holder must not move it to real code, or must first upgrade to an implementation
    with another upgrade path, or the collection loses its upgrades for good (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Second Self''s collection proxy (verified ERC721RandomizedCollection): mints need an ECDSA signature
    from the owner or the stored alternate signer, which the owner can replace with setAltSigner; no ERC-1271 path.
    A signer with real code is refused: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    impact liveness. Nothing is minted yet. The refuter objected that the action was incomplete: the alternate signer
    0x1BAA is also the key fixed in the proxy''s own upgradeTo (SecondSelf.sol line 483), which nothing can replace,
    so replacing it as a mint signer and then migrating it would lose the upgrade path. The reader agreed, rewrote
    the action to keep that key''s account free of real code, and added a sentence with the source checks. The fixed-signer
    row the reader had added for the upgrade key is covered by this card.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and mintAllow accept only ECDSA from owner() or alternateSignerAddress (erc_randomized.sol:1584), setAltSigner replaces it, and the proxy's upgradeTo fixes 0x1BAA\u2026 in code (SecondSelf.sol:483)"
  claims: "ff15985f637da93f89c52d1d78254785d213de798005192b432ac6bc0d2c96ea"
related: []
---

## What happens

This collection mints against an ECDSA signature from its owner or a stored alternate signer the owner can replace. A signer with real code is refused; an EIP-7702 delegation keeps working. Nothing is minted yet. The alternate signer also signs the proxy's upgrades, where nothing can replace it.

## Evidence

- [mint and mintAllow](https://etherscan.io/address/0x77f23779cfb1c30be694f6664ce425d95c17049a#code) recover the signature with ECDSA and accept only the owner or the alternate signer.
- [setAltSigner](https://etherscan.io/address/0x77f23779cfb1c30be694f6664ce425d95c17049a#code) replaces the alternate signer; only the owner, an account without code that has sent 313 transactions, can call it.
- The alternate signer at the block is [0x1BAA…6c52](https://etherscan.io/address/0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52), an account without code.

## Reviewer notes

### Mechanism

The proxy delegates every call to ERC721RandomizedCollection. mint (contracts/erc_randomized.sol, line 1897) and mintAllow (line 1844) recover the signer with OpenZeppelin ECDSA, which reverts when ecrecover returns no address (lines 1252-1254), and _checkValidSigner (line 1584) accepts only owner() or alternateSignerAddress. setAltSigner (line 1418, onlyOwner) replaces the alternate signer; transferOwnership (line 331) replaces the owner. At the block the owner is 0xca68ba6328cc29d022b2b30a3b4f9d1db4b55fff (no code, nonce 313) and the alternate signer is 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (no code, nonce 0, presumed live). Under EIP-8151 a signer with real code recovers no address and the mint reverts; the other signer still works, and the owner can name a new alternate signer by a direct call. totalMinted is 0: no mint has run, but maxSupply is 8,888 and a signer can open the sale at any time.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a direct mint without a signature: mint and mintAllow are the only callers of _mintRandom (lines 1848, 1900).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: buyToken (line 1468) checks the seller's own signature for resales; no token exists, so it is not part of this card.
- Ruled out: separate notice for the reader: the proxy's upgradeTo (SecondSelf.sol, lines 479-483) needs the owner as sender and a signature by 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52, a key fixed in the proxy's code; if that account takes real code the proxy can no longer be upgraded.
- Ruled out: the address holds no ETH; the copy 0x95fce38c603c294b8f7af961bb982d9c41f85007 (Sushi Blocks) runs the same implementation behind its own proxy, with 81 minted and 0.375 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
