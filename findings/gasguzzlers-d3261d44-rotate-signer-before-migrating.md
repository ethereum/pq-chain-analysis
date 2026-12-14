---
id: gasguzzlers-d3261d44-rotate-signer-before-migrating
format: 2
title: Gas Guzzlers whitelist mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The mints accept only the stored signer's ECDSA signature; the owner can replace that key before
  it takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  name: GasGuzzlers
  code: verified
  code_url: https://etherscan.io/address/0xff2a0448eca68a62a744220463018247b4121f64#code
  proxy_of: '0xff2a0448eca68a62a744220463018247b4121f64'
  copies: 2
  family: 7cfc5ca1964e262be7131f6ac40bf51a
  upgradeable: 'yes'
  admin: '0xe68bc7c216d8d2cae94c871c2a06b4eb5245916c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 71
impact: liveness
action: Replace the designated signer with setDesignatedSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: signer-slot
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  line: 65
  has: address public designatedSigner;
  says: the whitelisting key is stored in the contract's state
  for:
  - evidence-1
  - justification
  - what
- id: signer-doc
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  line: 88
  has: '@param _designatedSigner Public address of dedicated private key used for Whitelisting'
  says: the source describes the stored key as a dedicated key used for whitelisting
  for:
  - evidence-2
- id: ea-claim
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  line: 158
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the early access claim requires the signature to recover to the stored signer
  for:
  - evidence-1
  - what
- id: ea-mint
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  line: 189
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the early access mint requires the signature to recover to the stored signer
  for:
  - evidence-1
  - what
- id: bl-mint
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  line: 220
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the blacklist mint requires the signature to recover to the stored signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/utils/GasGuzzlersWhitelist.sol
  line: 54
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the whitelist signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xff2a0448eca68a62a744220463018247b4121f64'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no contract-signature check
  for:
  - notes
- id: sig-recover
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: getSigner((address,uint256,bytes))(address)
  args:
  - - '0x2be60b0fb138479f7333086cc2460620436a110e'
    - 2
    - '0x108cba865f18e00cf002346905a3c8c462e0b7d5c77af23c866f2d0a2a81649f6cd63e5ef7008f2b14fa0ba624ba228f88f7a49c062dc63fc82d3a54523ad8d81b'
  is: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  says: a whitelist signature used in a real mint recovers to the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 313
  - 316
  has: function setDesignatedSigner(address _signer) external onlyOwner
  says: the owner replaces the stored key with setDesignatedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: owner()(address)
  is: '0xc4d38a7c3cebeeeac5fcf7d7bbfbbcab826aba1a'
  says: the owner that can call setDesignatedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc4d38a7c3cebeeeac5fcf7d7bbfbbcab826aba1a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xc4d38a7c3cebeeeac5fcf7d7bbfbbcab826aba1a'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the stored signer is an account with no code at the block
  for:
  - notes
- id: ea-window
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: EA()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1664042400
  - 1664053200
  - 3
  - 5284
  - 55500000000000000
  says: the early access window ended in September 2022
  for:
  - evidence-3
  - what
- id: ea-claim-window
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: EAclaim()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1664042400
  - 1664049600
  - 1
  - 1176
  - 55500000000000000
  says: the early access claim window ended in September 2022
  for:
  - evidence-3
  - what
- id: bl-window
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: BL()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1664042400
  - 1664053200
  - 3
  - 2481
  - 55500000000000000
  says: the blacklist window ended in September 2022
  for:
  - evidence-3
  - what
- id: supply
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: totalSupply()(uint256)
  is: 3800
  says: the minted supply is 3,800 tokens
  for:
  - evidence-3
  - what
- id: cap
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: maxSupply()(uint256)
  is: 3800
  says: the supply cap is 3,800
  for:
  - evidence-3
  - what
- id: raise-cap
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 318
  - 321
  has: function setMaxSupply(uint256 _supply) external onlyOwner
  says: the owner can raise the cap above the minted supply
  for:
  - what
- id: new-ea-window
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 327
  - 342
  has: EA.startTime = _startTime;
  says: the owner can set a new early access window
  for:
  - what
- id: new-claim-window
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 344
  - 359
  has: EAclaim.startTime = _startTime;
  says: the owner can set a new claim window
  for:
  - what
- id: new-bl-window
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 361
  - 376
  has: BL.startTime = _startTime;
  says: the owner can set a new blacklist window
  for:
  - what
- id: public-mint
  source: '0xff2a0448eca68a62a744220463018247b4121f64'
  file: contracts/GasGuzzlersMint.sol
  lines:
  - 244
  - 266
  has: function publicMint(uint256 _amount)
  says: the public mint is a separate function with no whitelist argument
  for:
  - notes
- id: impl-slot
  storage: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xff2a0448eca68a62a744220463018247b4121f64'
  says: the proxy runs the implementation whose source is read
  for:
  - notes
- id: tx-mint
  tx: '0xa556c1d8ea5b3c39328ad5f7c8417176c1594576c1955c19f91016e1ded43baa'
  to: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  ok: true
  says: a real blacklist mint succeeded in September 2022
  for:
  - notes
- id: pb-window
  call: '0xd3261d448619d57da181c846b7c46d41aeb59dd9'
  fn: PB()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1664053200
  - 1672693200
  - 3
  - 5513
  - 55500000000000000
  says: the public window ended in January 2023
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3261d44, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GasGuzzlers 0xd3261d44, verified source read at the block: the whitelist mints recover each signature
    with ECDSA and compare it with the stored designatedSigner (0x2141fc90, an account with no code at the block),
    which setDesignatedSigner replaces and only the owner (0xc4d38a, a live EOA) can call. No ERC-1271 selector
    is in the code. The path is dormant but reopenable: the EA, EAclaim and BL windows ended 2022-09-24 and totalSupply
    equals maxSupply at 3,800, while the owner can raise the cap and set new windows; publicMint is a different
    phase and also closed. A signer whose account takes real code stops the whitelist mints until the owner sets
    a new key: PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. The refuter tried all 13 attempts,
    agreed, and noted only that the justification''s ''the mints'' means the whitelist mints, which the title and
    What happens say. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the whitelist mints compare each ECDSA recovery with the stored designatedSigner, the owner can replace it, and the closed windows and cap are owner-settable."
  claims: "c85c6eff53aae6bedd16e4895d0d87cb41db5efc340eab420ad97091e18db0ef"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the whitelist mints recover with ECDSA against the stored signer the owner can replace, and the closed windows and full cap are owner-settable."
  claims: "c85c6eff53aae6bedd16e4895d0d87cb41db5efc340eab420ad97091e18db0ef"
related: []
---

## What happens

Whitelist mints accept only a signature that recovers to the stored signer. If that signer's account takes real code, they revert until the owner replaces the key. At the block the whitelist windows are closed and the supply is at its cap, so the mints are dormant; the owner can reopen them.

## Evidence

- The [verified source](https://etherscan.io/address/0xff2a0448eca68a62a744220463018247b4121f64#code) recovers each whitelist signature with ECDSA and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0xc4d38a7c3cebeeeac5fcf7d7bbfbbcab826aba1a) is an ordinary account that can replace the whitelisting key with setDesignatedSigner.
- At the block [the contract](https://etherscan.io/address/0xd3261d448619d57da181c846b7c46d41aeb59dd9) has closed its whitelist windows and minted all 3,800 tokens.

## Reviewer notes

### Mechanism

Whitelist.getSigner (GasGuzzlersWhitelist.sol:27-29) hashes the whitelist tuple with the EIP-712 domain and recovers the signer with ECDSAUpgradeable.recover (line 54). earlyAccessClaim, earlyAccessMint and blackListMint each require getSigner(_whitelist) == designatedSigner (GasGuzzlersMint.sol:158, 189, 220), a state variable (line 65) that setDesignatedSigner (lines 313-316, onlyOwner) replaces. ECDSAUpgradeable.tryRecover turns a zero recovery into RecoverError.InvalidSignature and recover reverts on it, so under EIP-8151 a signer whose account holds real code makes all three mints revert. Guards at the block: the EA, EAclaim and BL windows ended on 2022-09-24 and totalSupply equals maxSupply (3,800), so all three mints revert today; setMaxSupply (318-321) and setEAconditions, setEAclaimConditions and setBLconditions (327-393), all onlyOwner, can reopen them, and owner() is 0xc4D38a7c3cEBeeEaC5FcF7d7bBfbBcaB826aBA1A, an EOA with nonce 4 and no code. A blackListMint from September 2022 (0xa556c1d8ea5b3c39328ad5f7c8417176c1594576c1955c19f91016e1ded43baa) succeeded, and its signature still recovers to the stored signer at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No contract-signature alternative: the only recovery in the code is ECDSAUpgradeable.recover, and the ERC-1271 selector 0x1626ba7e is absent from the implementation (no-1271).
- Ruled out: The public mint needs no signature, but it is the public phase at its own price and limit, and its phase ended on 2023-01-02 with the supply at the same cap: a different act on other terms, not a way for a whitelisted buyer to mint (public-mint, pb-window).
- Ruled out: The claim path has no supply check: earlyAccessClaim has no checkSupply modifier, so its window alone closes it, and setEAclaimConditions (onlyOwner) can set a new one (ea-claim, new-claim-window).
- Ruled out: The stored signer is an EOA at the block (signer-code), so the path is not already closed by the signer holding code.
- Ruled out: The mints are closed at the block by their windows and, for the two that check it, by the supply cap, but the owner EOA can reopen both (raise-cap, new-ea-window, new-claim-window, new-bl-window, owner, owner-code, owner-nonce): dormant, not closed for good.
- Ruled out: The proxy's implementation slot names 0xff2a0448eca68a62a744220463018247b4121f64, so the source read is the code that runs at the proxy (impl-slot).
- Ruled out: No replay is cited: the dossier lists none for this code, so the card rests on the source and the state read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
