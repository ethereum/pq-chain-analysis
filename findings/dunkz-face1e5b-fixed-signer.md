---
id: dunkz-face1e5b-fixed-signer
format: 2
title: Dunkz allowlist mints stop if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  name: Dunkz
  code: verified
  code_url: https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06a34fb62a02b02e945886016927c0601cb643bb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code while claims and member mints remain; a new deployment
  is the only way to change it.
evidence_level: source
checks:
- id: signer
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  line: 89
  has: address constant private _signer = 0xE5cb964B8b21491929414b969078CcF7FeCD4725;
  says: the mint signer is a constant fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerbytes
  bytecode: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  has: e5cb964b8b21491929414b969078ccf7fecd4725
  says: the signer address is embedded in the runtime code
  for:
  - action
- id: validate
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  line: 442
  has: return msgHash.recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: secure
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  line: 482
  has: require(validateSigner(msgHash, signature, _signer), "invalid signer");
  says: secureMint requires the fixed signer's signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: claim
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  line: 504
  has: require(validateSigner(msgHash, signature, _signer), "invalid signer");
  says: claim requires the fixed signer's signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: msgsender
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  lines:
  - 509
  - 511
  has: _safeMint(msg.sender);
  says: claim mints the tokens to the caller, a user
  for:
  - whose
- id: recover
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: publicmint
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: contracts/Dunkz.sol
  lines:
  - 452
  - 459
  has: require(_minted[msg.sender].mint + count <= maxPublic, "exceed allocation");
  says: the public mint needs no signature
  for:
  - what
- id: live
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: publicLive()(bool)
  is: true
  says: public minting is live at the block
  for:
  - evidence-2
  - what
- id: locked
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: isLocked()(bool)
  is: false
  says: the contract is not locked, so claim and secureMint are open
  for:
  - evidence-2
  - what
- id: minted
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: publicMinted()(uint256)
  is: 1966
  says: 1,966 public tokens minted
  for:
  - evidence-2
  - what
- id: max
  call: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  fn: publicMax()(uint256)
  is: 3000
  says: the public cap is 3,000
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xe5cb964b8b21491929414b969078ccf7fecd4725'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: who-sends
  source: '0xface1e5b3fc784c7715b8fd6fc1ce2c023158547'
  file: '/contracts/Dunkz.sol'
  line: 488
  has: '_safeMint(msg.sender);'
  says: 'secureMint gives the result to its sender, who brings the signature'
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
- who: r-face1e5b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dunkz: claim and secureMint accept only a signature from the signer 0xE5cb...4725 fixed in code,
    with no setter and no ERC-1271; public minting is live and the 0.02 ETH public mint needs no signature. PQ-17
    migration notice, INFORMATIONAL. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a signer fixed in code with no setter, a migration notice at INFORMATIONAL."
  claims: "4b5ea447e4bec01067d66440c031cc7a45e04e3c8d14d9ccc837d941675a50e9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "74f47330b382ab8533d5e27ba6c50eb8e002f5e6ebdc8e874d487d0494323236"
related: []
---

## What happens

Dunkz lets members mint and punk holders claim only with a signature from one key fixed in its code. Minting is open, with 1,034 public tokens left. If that key's account takes real code, both paths refuse it and users can't make it vouch; the paid public mint stays open.

## Evidence

- [Dunkz](https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#code) sets the signer as a constant and requires its ECDSA signature in secureMint and claim.
- [Dunkz](https://etherscan.io/address/0xface1e5b3fc784c7715b8fd6fc1ce2c023158547#readContract) reports public minting live, not locked, 1,966 of 3,000 public tokens minted.

## Reviewer notes

### Mechanism

secureMint (lines 474-490) and claim (lines 497-512) hash this contract, msg.sender, a tag, the allocation and the count (generateHash, lines 424-431), then require validateSigner (line 442), which recovers the signature with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 157) and compares it with _signer, a constant at line 89. The signer's address is embedded in the runtime bytecode. The contract has no proxy and no function that writes the signer, so only a new deployment changes it. Under EIP-8151 the recovery fails once that account has real code, and both functions revert. mint (lines 452-467) needs no signature and stays open at 0.02 ETH, up to 5 per address. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: validateSigner only compares the recovered address (line 442).
- Ruled out: a key already with code: the signer has no code and nonce 0 at the block, so it is a plain key that has never sent a transaction.
- Ruled out: path closed: publicLive is true, isLocked is false and 1,034 public tokens remain at the block.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: NativeMetaTransaction.executeMetaTransaction recovers the user's own signature (line 99); that is a different issue (a user's signed shortcut), not this row; generateHash uses msg.sender, not the meta-transaction sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
