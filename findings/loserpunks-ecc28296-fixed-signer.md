---
id: loserpunks-ecc28296-fixed-signer
format: 2
title: 'loserpunks: its mint signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  name: loserpunks
  code: verified
  code_url: https://etherscan.io/address/0xecc28296f247039e4db1b9020b5cfd88d894d038#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdaa3c3996699f9cb1085e2731f3c8f2e85f792ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  file: loserpunks.sol
  line: 1208
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid signer");
  says: mint recovers the signer with ecrecover and requires cSigner
  for:
  - evidence-1
  - justification
  - what
- id: signer-fixed
  source: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  file: loserpunks.sol
  line: 1192
  has: address public immutable cSigner;
  says: 'the signer is immutable: no function can replace it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-set
  source: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  file: loserpunks.sol
  line: 1197
  has: cSigner = 0x32715879DD1fFBFa99F0A54F802E163FBA4fDE29;
  says: the constructor writes the signer once
  for:
  - evidence-1
  - what
- id: supply-check
  source: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  file: loserpunks.sol
  line: 1206
  has: require(totalSupply() < MAX_SUPPLY, "All tokens minted");
  says: the only guard before the recovery is the supply cap
  for:
  - what
- id: supply
  call: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  fn: totalSupply()(uint256)
  is: '255'
  says: 255 tokens are minted
  for:
  - what
- id: max
  call: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  fn: MAX_SUPPLY()(uint256)
  is: '667'
  says: the cap is 667
  for:
  - what
- id: signer-call
  call: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  fn: cSigner()(address)
  is: '0x32715879dd1ffbfa99f0a54f802e163fba4fde29'
  says: the signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x32715879dd1ffbfa99f0a54f802e163fba4fde29'
  is: empty
  says: the signer is an account without code
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x32715879dd1ffbfa99f0a54f802e163fba4fde29'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: selfmint
  source: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  file: loserpunks.sol
  lines:
  - 1217
  - 1222
  has: function selfMint(uint256[] memory ids) public onlyOwner {
  says: the owner mints without a signature
  for:
  - evidence-3
  - justification
- id: owner
  call: '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  fn: owner()(address)
  is: '0xdaa3c3996699f9cb1085e2731f3c8f2e85f792ce'
  says: the owner is set, not renounced
  for:
  - evidence-3
- id: owner-code
  code: '0xdaa3c3996699f9cb1085e2731f3c8f2e85f792ce'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xecc28296f247039e4db1b9020b5cfd88d894d038'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
  - justification
- id: "who-sends"
  source: "0xecc28296f247039e4db1b9020b5cfd88d894d038"
  file: "loserpunks.sol"
  line: 1212
  has: "_safeMint(msg.sender, ids[i]);"
  says: "mint acts for its sender: minters send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ecc28296, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: loserpunks NFT: signed mint checks ecrecover against cSigner, an immutable set in the constructor;
    open at the block (255 of 667 minted; publicMintflag is never read). Migration notice (PQ-17), re-rated from
    MEDIUM to INFORMATIONAL. Fix: a new deployment; the owner can still mint with selfMint. whose and project left
    empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All claims settled: mint requires ecrecover==immutable cSigner (loserpunks.sol:1208, 1192), no setter or ERC-1271 path, 255/667 keeps it open, selfMint owner-only; PQ-17 fits"
  claims: "3c5870d4d9e18ea2ba699fff6902c79b3328ba6fbb19bb1295d70b86082d4a94"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable cSigner read by call, codeless, never sent, set in the constructor; mint only, owner's selfMint stays, no ETH held; INFORMATIONAL and unfixed third-party hold; all checks ok"
  claims: "2e52ea43b10742127698feeba08a7d89a260693c1433973a47284984c064e59e"
related: []
---

## What happens

loserpunks mints its NFTs to anyone who sends a signature from one signer fixed at deployment. Signed minting is open: 255 of 667 tokens are minted. If that signer's account takes real code, its signatures fail. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xecc28296f247039e4db1b9020b5cfd88d894d038#code) recovers the signature with ecrecover and requires the immutable cSigner, set in the constructor.
- The signer is [0x3271…de29](https://etherscan.io/address/0x32715879dd1ffbfa99f0a54f802e163fba4fde29), an account without code that has never sent a transaction.
- The owner can still [mint without a signature](https://etherscan.io/address/0xecc28296f247039e4db1b9020b5cfd88d894d038#code) with selfMint; the contract holds no ETH.

## Reviewer notes

### Mechanism

mint (loserpunks.sol, lines 1205-1215) hashes the caller and the token ids with sha256, recovers the signer with the ecrecover precompile on line 1208 and requires it to equal cSigner. cSigner is declared immutable on line 1192 and written once in the constructor on line 1197, so no function can replace it and the contract is not a proxy. The only guard before the recovery is totalSupply() < MAX_SUPPLY (line 1206): 255 of 667 at the block, so the path is open. publicMintflag (line 1193) is declared but never read. Under EIP-8151 a signer with real code recovers no address and every signed mint reverts with Invalid signer; an EIP-7702 delegation still recovers. selfMint (lines 1217-1225) lets the owner, an account without code, mint the remaining supply to itself without a signature, so the collection is not stuck for the owner, but public minters have no other path. The contract holds 0 ETH; withdraw (line 1254) sends the balance to the owner. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and mint has no code-size branch (lines 1205-1215).
- Ruled out: a closed path: the supply cap is not reached (255 of 667) and publicMintflag is never read, so signed minting is open at the block.
- Ruled out: an unset key: cSigner reads 0x32715879dd1ffbfa99f0a54f802e163fba4fde29 at the block, an account without code; nonce 0 means it never sent a transaction, which does not show the key is lost.
- Ruled out: a rated issue: the recovery is a plain ecrecover call with all gas forwarded by the compiler, and the signature is checked at mint time only, not rechecked later on someone else's behalf.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
