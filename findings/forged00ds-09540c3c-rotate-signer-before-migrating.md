---
id: forged00ds-09540c3c-rotate-signer-before-migrating
format: 2
title: Unused ForgeD00ds copy stops minting if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the active owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  name: ForgeD00ds
  code: verified
  code_url: https://etherscan.io/address/0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786#code
  copies: 5
  family: fd6e6681047ac256967dd393fcc075dd
  upgradeable: 'no'
  admin: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: ForgeD00ds.sol
  line: 49
  has: require(ECDSA.recover(digest, signature) == trustedSigner, "Invalid signature");
  says: mint requires the ECDSA recovery of the signed digest to equal the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: safemint
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: ForgeD00ds.sol
  line: 55
  has: _safeMint(msg.sender, tokenId);
  says: the only mint call, inside mint after the signature check
  for:
  - what
- id: setsigner
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: ForgeD00ds.sol
  lines:
  - 68
  - 72
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces trustedSigner with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: counter
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: ForgeD00ds.sol
  line: 51
  has: uint256 tokenId   = _nextTokenId++;
  says: the token counter rises in mint
  for:
  - what
- id: counter2
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: ForgeD00ds.sol
  lines:
  - 81
  - 83
  has: return _nextTokenId - 1;
  says: totalMinted is the number of tokens minted
  for:
  - what
- id: ozzero
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: ozthrow
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: signer
  call: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  fn: trustedSigner()(address)
  is: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  says: the stored signer key
  for:
  - action
  - what
- id: signercode
  code: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: owner
  call: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  fn: owner()(address)
  is: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: 761
  says: the owner has sent 761 transactions by block 26,438,999
  for:
  - justification
- id: ownernonce-deploy
  nonce: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  is: 366
  at: 24975934
  says: the owner had sent 366 transactions at the deployment block, so 395 since
  for:
  - justification
- id: paused
  call: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  fn: paused()(bool)
  is: false
  says: mint is not paused
  for:
  - notes
- id: minted0
  call: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has been minted at this address
  for:
  - evidence-2
  - what
- id: before
  code: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  is: empty
  at: 24975933
  says: no code at block 24,975,933
  for:
  - what
- id: deployed
  code: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  is: contract
  at: 24975934
  says: the contract exists from block 24,975,934
  for:
  - what
- id: later-before
  code: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  is: empty
  at: 24975934
  says: the other ForgeD00ds had no code yet when this one was deployed
  for:
  - what
- id: later-name
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: name()(string)
  is: ForgeD00ds
  says: the later deployment is a ForgeD00ds
  for:
  - evidence-2
  - what
- id: later-minted
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: totalMinted()(uint256)
  is: 15
  says: the later ForgeD00ds has minted 15 tokens
  for:
  - evidence-2
  - what
- id: later-owner
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: owner()(address)
  is: '0x3c8a28d73012fff9004ed714a9b667be3f5b13ed'
  says: the later ForgeD00ds has the same owner
  for:
  - evidence-2
  - what
- id: later-signer
  call: '0x66ed922cf032366e9b751063818d1265a18c3b05'
  fn: trustedSigner()(address)
  is: '0xb66ad315f29469e8a96d834b6667714f8a65ed03'
  says: the later ForgeD00ds trusts the same signer
  for:
  - notes
- id: ecr
  source: '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-09540c3c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ForgeD00ds (unused copy): mint accepts only an ECDSA signature from the stored trustedSigner
    0xb66a (no code); a zero recovery reverts ECDSAInvalidSignature(); the owner (EOA, nonce 761) can setSigner.
    Open but unused: not paused, totalMinted 0 since block 24,975,934; a later copy 0x66ed by the same owner and
    signer has minted 15 (now an added row). LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ForgeD00ds.sol:49 requires the trusted signer's ECDSA signature; setSigner permits rotation, and pinned checks confirm the mint path is open but dormant, with no duplicate."
  claims: "2f4bc04b9bfe8ba30299035480cb1a888c10d001f728c53613fc03a2d63de41b"
related: []
---

## What happens

This ForgeD00ds copy mints an NFT only with an ECDSA signature from its stored signer. Nobody has minted here since deployment at block 24,975,934; a later copy by the same owner has minted 15. If the signer's account takes real code, mint reverts until the owner sets a new signer.

## Evidence

- [mint](https://etherscan.io/address/0x09540c3cf3b6cbcba63abbbe808df2b6d0ac4786#code) needs ECDSA to recover the stored trustedSigner; setSigner, owner only, replaces it.
- totalMinted is 0 here; the owner's later [ForgeD00ds](https://etherscan.io/address/0x66ed922cf032366e9b751063818d1265a18c3b05) has minted 15.

## Reviewer notes

### Mechanism

mint (lines 33-57) is whenNotPaused, requires an unexpired expiry and an unused dnaHash, builds an eth-signed digest of the caller, dnaHash, expiry, chain id and this address, and requires ECDSA.recover of it to equal trustedSigner (line 49); it then mints the next token id to the caller. No other function mints. Under EIP-8151 a signer with real code makes ecrecover return zero, and OpenZeppelin's tryRecover turns a zero recovery into the custom error ECDSAInvalidSignature(), so every mint reverts; an EIP-7702 delegation at the signer still recovers. setSigner (lines 68-72, onlyOwner) replaces the key. At block 26,438,999 paused is false, trustedSigner is 0xb66a...ed03, an account with no code and nonce 0, and the owner 0x3c8a...13ed is an account with no code whose nonce went from 366 at the deployment block 24,975,934 to 761. The signed path is open but dormant: totalMinted is 0, and the counter rises only in mint. The same owner and the same signer run a later ForgeD00ds at 0x66ed...3b05, which had no code at block 24,975,934 and whose totalMinted is 15.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mint compares only the ECDSA recovery with trustedSigner (line 49).
- Ruled out: a mint without a signature: _safeMint is called only at line 55, inside mint.
- Ruled out: an unset key or a key already with code: trustedSigner is 0xb66a...ed03, an account with no code.
- Ruled out: a closed path: paused is false and the owner is an account with no code that has sent transactions since deployment.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (ECDSA line 190).
- Ruled out: the later ForgeD00ds 0x66ed...3b05 uses the same signer and owner; it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
