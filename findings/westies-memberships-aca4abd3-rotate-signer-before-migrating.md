---
id: westies-memberships-aca4abd3-rotate-signer-before-migrating
format: 2
title: Westies membership mints fail if the whitelist signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the key holder moves that account to real code, and the owner can set another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  name: Westies_Memberships
  project: westies
  code: verified
  code_url: https://etherscan.io/address/0xaca4abd361008b19b9759d9ed1613ac8a3ee0114#code
  copies: 2
  family: a3ff0be6fd740cf9a1d214ae63be7e7c
  upgradeable: 'no'
  admin: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the stored signing key with setWhitelistSigningAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: mintfn
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 1748
  has: function publicMint(uint _tokenId, bytes calldata _signature) public payable requiresWhitelist(_signature){
  says: the only public mint takes a signature and runs the whitelist check
  for:
  - evidence-1
  - what
- id: recover
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 600
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist check recovers the signature's signer
  for:
  - evidence-1
  - what
- id: require
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 601
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered signer must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: unsetguard
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 585
  has: require(whitelistSigningKey != address(0), "whitelist not enabled");
  says: a mint needs the stored key to be set
  for:
  - what
- id: setter
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 580
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the contract's owner can replace the stored signing key
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  fn: owner()(address)
  is: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  says: the owner that can call the setter is this address at the block
  for:
  - action
  - justification
  - what
- id: owneralive
  nonce: '0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4'
  min: 1
  says: the owner has sent transactions, so it is a live account that can call the setter
  for:
  - action
  - justification
  - what
- id: ecrecoverline
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  lines:
  - 271
  - 274
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the recovery goes to the precompile, and an empty answer becomes a recovery error
  for:
  - evidence-2
  - what
- id: ecrevert
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  lines:
  - 128
  - 129
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: that recovery error reverts the mint
  for:
  - what
- id: adminmint
  source: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  file: Westies_Memberships.sol
  line: 1736
  has: function adminMint(address[] calldata _receivers, uint _tokenId) public onlyOwner {
  says: the owner can mint directly without a signature, so minting does not die with the key
  for:
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s spec at the pinned commit: the address is returned only for empty code or a 7702 delegation
    indicator'
  for:
  - evidence-2
  - what
- id: keyset
  storage: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  slot: '0x4'
  is: '0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3'
  says: the stored whitelist signing key at the block is 0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3
  for:
  - what
- id: tokenlive
  storage: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b60'
  is: 1
  says: membership token 1's validated flag at the block, set
  for:
  - what
- id: tokenopen
  storage: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b61'
  is: 0
  says: membership token 1's paused flag at the block, minting not paused
  for:
  - what
- id: tokenminted
  storage: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5c'
  is: 50
  says: membership token 1's minted count at the block, under its supply
  for:
  - what
- id: tokensupply
  storage: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5d'
  is: 10000
  says: membership token 1's supply cap at the block
  for:
  - what
- id: signercode
  code: '0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3'
  is: empty
  says: the stored key's address holds no code at the block, so the signed path still works today
  for:
  - notes
- id: signernonce
  nonce: '0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3'
  is: 0
  says: the stored key's address has never sent a transaction
  for:
  - notes
- id: noerc1271a
  selector: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code answers no final ERC-1271 signature check
  for:
  - notes
- id: noerc1271b
  selector: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code answers no legacy ERC-1271 signature check either
  for:
  - notes
- id: minttx
  tx: '0xb7e3aa180ab7ae65d3a827ec154c178197f2771d16860879cf8f4bc5c361c83c'
  to: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  ok: true
  says: a real publicMint of token 1 to this contract, successful in block 15,819,218
  for:
  - evidence-3
- id: mintlog
  logs: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  topic: '0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62'
  from: 15819218
  to: 15819218
  topics:
  - '0x0000000000000000000000009c684c297e6bad68e8251afa74b9c88b4ace3272'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000009c684c297e6bad68e8251afa74b9c88b4ace3272'
  count: 1
  says: 'that transaction''s ERC-1155 mint log: one token minted from zero to its sender'
  for:
  - evidence-3
- id: project
  call: '0xaca4abd361008b19b9759d9ed1613ac8a3ee0114'
  fn: contractURI()(string)
  is: https://assets.westies.io/ipfs/QmRbYoN7hHUNjt3M9dzTdrNAAthsqmKSm42kxyCMr92Wb8
  says: the contract's own on-chain metadata URL names the westies.io domain of the team that has to act
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aca4abd3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Westies membership contract (verified source): the public mint''s requiresWhitelist modifier
    recovers an EIP-712 signature with plain ECDSA and requires it to equal the stored whitelist key in slot 4 (0x57e288f3,
    set, codeless, never-transacting) — exactly the address all 49 recorded whitelist recoveries returned — replaceable
    only by the owner''s setWhitelistSigningAddress, with the owner a live EOA (nonce 50) who can also mint without
    a signature via adminMint (named on the card as the exception). Re-rated LOW to INFORMATIONAL: PQ-17 migration
    notice — every public mint reverts once the key''s account takes real code, until the owner stores another key;
    an EIP-7702 delegation keeps working. Path open (token 1 validated, unpaused, 50 of 10,000 minted); the last
    signed-mint recovery was at block 16,843,295 (March 2023; recent calls only transfers/approvals — stated in
    the Reviewer notes as log-only). A second address runs this code in the same family and keeps its own state
    (listed on the lane task); 0 ETH held. Author and refuter agree (22 re-run checks including the pinned EIP-8151
    spec ref); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok and every cited line matches: one stored ecrecover key (580-603), owner-replaceable, key set with no code; PQ-17 fits, no duplicate."
  claims: "a1ea0d85c199699f14bbd7ab9ae1b59feca6524c5e1947fd83123b393e2d9d86"
related: []
---

## What happens

Public mints need an EIP-712 signature from one stored signing key. If that account takes real code, public mints fail until the owner sets another key; the owner can also mint directly, and an EIP-7702 delegation keeps working. At the block the key is set and token 1 is open to mint.

## Evidence

- The [verified source](https://etherscan.io/address/0xaca4abd361008b19b9759d9ed1613ac8a3ee0114#code) checks each mint signature with ECDSA and requires the signer to be the one stored key.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) that recovery returns nothing for an account with real code, so the mint reverts.
- A real [mint](https://etherscan.io/tx/0xb7e3aa180ab7ae65d3a827ec154c178197f2771d16860879cf8f4bc5c361c83c) to this contract succeeded in October 2022.

## Reviewer notes

### Mechanism

publicMint (line 1748) is the contract's only public mint; the modifier requiresWhitelist (lines 584-603) needs the stored key set (line 585), rebuilds the EIP-712 digest over Minter(address wallet) with the wallet set to the caller, and recovers the signature with ECDSA (line 600), which calls the ecrecover precompile (line 271); the recovered address must equal the stored whitelistSigningKey (line 601), which only setWhitelistSigningAddress (line 580, onlyOwner) can replace. Under EIP-8151 an account with real code recovers as empty output, the library turns that into a recovery error and the mint reverts (lines 271-274, 128-130) before the comparison with the stored key; an account holding only a 7702 delegation still recovers. At block 26,438,999: owner 0x2621feA5C841F09f3d7f5e60EA35Acd4A0F2F9A4 (an EOA with 50 transactions); stored key 0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3 (no code, no transactions); token 1 validated, not paused, 50 of 10,000 minted. The study's trace tables hold 49 whitelist recoveries of this key, the last at block 16,843,295 (March 2023); the latest traced calls are transfers and approvals, with no recoveries. The owner can mint without a signature (adminMint, line 1736) and burn needs none (line 1759). A second address runs this code (the family holds 2 addresses); its state is its own.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A signer with code asked another way: the mint path recovers with the ECDSA precompile and compares an address; the runtime code answers neither ERC-1271 signature check (checks noerc1271a, noerc1271b).
- Ruled out: The key unset or already with code: it is set (check keyset) to an address with no code that has never sent a transaction (checks signercode, signernonce).
- Ruled out: The path closed for good: token 1 is validated, not paused and not sold out (checks tokenlive, tokenopen, tokenminted, tokensupply), and the owner can pause and unpause with togglePause.
- Ruled out: A second public mint without a signature: adminMint (line 1736) and initiateToken (line 1726) are owner-only, and burn only destroys.
- Ruled out: A failure with nobody migrating: the recovery is a plain Solidity ecrecover call that gets the caller's remaining gas, no fixed gas amount is in the code, and a mint sender sets their own gas limit; the study lists no replay for this code family.
- Ruled out: The wrong code: the verified source at this address is the membership contract the row names; the fetched source matches the dossier's copy line for line.
- Ruled out: This address not in use: 5 transactions called it in the last 90 days (the dossier's read), the latest ones transfers and approvals of its tokens; a second address runs the same code and keeps its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
