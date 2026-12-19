---
id: woodlanderz-smartcontract-6d18b69f-rotate-signer-before-migrating
format: 2
title: Allowlist mints stop if a signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account moves to real code; the owner can replace the keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  name: Woodlanderz_SmartContract
  code: verified
  code_url: https://etherscan.io/address/0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf#code
  copies: 2
  family: bad557eddb0d72926ff3c4084cbf2830
  upgradeable: 'no'
  admin: '0xb1a2ac5f460e26a90dcca1292e7095d0561ab56f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer key with setSigners before that key's account moves to real code.
evidence_level: source
checks:
- id: wl1
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  line: 2193
  has: require(recoverSigner(signature) == signers.signerAddress1, "Address is not allowlisted");
  says: the first allowlist mint requires the recovered signer to be stored key 1
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  line: 2229
  has: require(recoverSigner(signature) == signers.signerAddress4, "Address is not allowlisted");
  says: the free holder mint requires the recovered signer to be stored key 4
  for:
  - evidence-1
  - what
- id: digest
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  line: 2325
  has: return messageDigest.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  lines:
  - 2353
  - 2358
  has: function setSigners(address _signerAddress1, address _signerAddress2, address _signerAddress3, address _signerAddress4)
    external onlyOwner
  says: the owner replaces all four signer keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: toggles
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  lines:
  - 2294
  - 2311
  has: function togglePresale() external onlyOwner
  says: the owner turns the presale and the holder mint on and off
  for:
  - what
- id: withdraw
  source: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  file: Woodlanderz_SmartContract.sol
  lines:
  - 2377
  - 2387
  has: function withdraw(uint256 amountPercent, address receiver) external onlyOwner nonReentrant
  says: the sale's ETH goes to the owner and a receiver it names
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: keys
  call: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  fn: signers()(address,address,address,address)
  is:
  - '0x00f8fd86805c3c55379aac4c7c93f1d2965f74f7'
  - '0xdad48e668b4edf8045a6ae0b2c09ad35279e3e51'
  - '0xd5ce22a4995e694a41a7c1b0678f803d98cc7673'
  - '0x5ef55acd6097760c2bea1caaacd55570175a79ef'
  says: four signer keys are stored
  for:
  - what
- id: owner
  call: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  fn: owner()(address)
  is: '0xb1a2ac5f460e26a90dcca1292e7095d0561ab56f'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xb1a2ac5f460e26a90dcca1292e7095d0561ab56f'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb1a2ac5f460e26a90dcca1292e7095d0561ab56f'
  is: 82
  says: the owner has sent 82 transactions
  for:
  - evidence-2
  - justification
  - what
- id: presale
  call: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  fn: isPresaled()(bool)
  is: false
  says: the first two allowlist mints are off
  for:
  - what
- id: holderoff
  call: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  fn: isHolderFreeMint()(bool)
  is: false
  says: the free holder mint is off
  for:
  - what
- id: wl3max
  call: '0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf'
  fn: settings()(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - 25000000000000000
  - 20000000000000000
  - 0
  - 2
  - 3
  - 0
  - 25000000000000000
  - 3
  - 1
  says: the third allowlist mint has a maximum of 0 per buyer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d18b69f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Woodlanderz: allowlist and free holder mints accept only a message signed by one of four stored
    keys (no code, no ERC-1271 path); the owner, a live account, replaces them with setSigners. The signed mints
    are off at the block but can be reopened; the public mint is open without a signature. PQ-17 migration notice,
    INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; a PQ-17 INFORMATIONAL notice"
  claims: "b299ad9757dd24c739e1e6b3d453110d38f0edd04ff3c38cc3644bb803299ace"
related: []
---

## What happens

This NFT sale lets allowlisted buyers mint, and holders mint free, with a message signed by one of four stored keys, checked with ECDSA. At the block those mints are off; the owner can turn them on. A key whose account moves to real code stops counting until the owner replaces it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6d18b69f498f5bee78620ef2bb418afa3d92bbaf#code) compares the ECDSA-recovered signer with a stored key; setSigners lets the owner replace all four.
- The [owner](https://etherscan.io/address/0xb1a2ac5f460e26a90dcca1292e7095d0561ab56f) is an account without code that has sent 82 transactions.

## Reviewer notes

### Mechanism

whitelist1Mint, whitelist2Mint, whitelist3Mint and holderMint each require recoverSigner(signature) to equal signerAddress1 to 4 (lines 2193, 2205, 2216, 2229). recoverSigner hashes msg.sender as an eth_sign message and calls OpenZeppelin ECDSA.recover (line 2325), which calls ecrecover with all gas. setSigners (onlyOwner, lines 2353-2358) replaces all four keys. At block 26,438,999: isPresaled false (closes whitelist1 and 2), isHolderFreeMint false, whitelist3MaxCount 0 (any quantity above 0 fails, and 0 reverts in ERC721A), isPaused false, isPublicMint true. The owner can reopen them with togglePresale, toggleHolderFreeMint and setSettings.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: recoverSigner only calls ECDSA.recover (line 2325).
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls the ecrecover builtin (line 2058), which forwards all gas.
- Ruled out: path closed for good: the owner is an account without code with nonce 82, so it can still reopen the signed mints and call setSigners.
- Ruled out: unsigned path: publicMint is open at the block without a signature, but the free holder mint and the allowlist prices have no unsigned path.
- Ruled out: key state: the four stored keys are set and have no code at the block.
- Ruled out: the second address running this code was not examined; the dossier lists no copy address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
