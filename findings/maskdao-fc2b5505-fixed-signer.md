---
id: maskdao-fc2b5505-fixed-signer
format: 2
title: MaskDAO claim mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the fixed claim signer takes real code; nothing replaces the key, and claimers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc2b5505ac58aee767df08284deb711518f80738'
  name: MaskDAO
  code: verified
  code_url: https://etherscan.io/address/0xfc2b5505ac58aee767df08284deb711518f80738#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are open; no function can replace the immutable
  signer.
evidence_level: source
checks:
- id: token
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  line: 953
  has: contract MaskDAO is ERC20, EIP712 {
  says: MaskDAO is an ERC-20 token contract
  for:
  - what
- id: claim-sel
  selector: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: claim(uint256,bytes32,bytes32,address)
  says: the contract carries claim(uint256,bytes32,bytes32,address)
  for:
  - what
- id: compare
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  line: 995
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "MaskDAO: Invalid signer");'
  says: claim recovers the signer with ecrecover and requires it to equal cSigner
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  line: 994
  has: bytes32 digest = keccak256(abi.encode(MINT_CALL_HASH_TYPE, msg.sender, amount));
  says: the signed digest binds the caller and the claimed amount
  for:
  - notes
- id: mint
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  lines:
  - 996
  - 997
  has: _mint(msg.sender, amount);
  says: after the signer check, claim updates total supply and mints the amount to the caller
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: immutable
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  line: 981
  has: address public immutable cSigner;
  says: the signer is an immutable set at deployment; no function can change it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  line: 976
  has: cSigner = _signer;
  says: the constructor sets the signer once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initial-supply
  source: '0xfc2b5505ac58aee767df08284deb711518f80738'
  file: MaskDAO.sol
  lines:
  - 957
  - 975
  has: _totalSupply = AMOUNT_DAO + AMOUNT_STAKING + AMOUNT_LP;
  says: the constructor sets total supply to the DAO, staking and LP mints, half of MAX_SUPPLY
  for:
  - action
  - evidence-3
  - what
- id: signer
  call: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: cSigner()(address)
  is: '0x0a6e88bf53d2a658580273f771f1ee2df3a82a4d'
  says: the signer the contract trusts at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x0a6e88bf53d2a658580273f771f1ee2df3a82a4d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x0a6e88bf53d2a658580273f771f1ee2df3a82a4d'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: total-supply
  call: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: totalSupply()(uint256)
  is: '500166550001050000000000000000000'
  says: total supply at the block is 500.16655 trillion MMD, above the initial 500 trillion
  for:
  - action
  - evidence-3
  - what
- id: max-supply
  call: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: MAX_SUPPLY()(uint256)
  is: '1000000000000000000000000000000000'
  says: the supply cap is 1 quadrillion MMD, so about half remains claimable
  for:
  - action
  - evidence-3
  - what
- id: decimals
  call: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals
  for:
  - evidence-3
- id: symbol
  call: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: symbol()(string)
  is: MMD
  says: the token's on-chain symbol is MMD
  for:
  - evidence-3
- id: no-1271
  selector: '0xfc2b5505ac58aee767df08284deb711518f80738'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc2b5505, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: MaskDAO 0xfc2b5505 (verified, not a proxy): claim mints MMD only on a signature recovering
    with ecrecover to the immutable cSigner (MaskDAO.sol 976, 981); no proxy, no upgrade function, no ERC-1271 path.
    PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed: third-party: claimants submit the fixed key''s
    signature and cannot make it vouch, and the signer loses no funds. The signer 0x0a6e88bf... has no code and
    nonce 0; claim is live (500.16655T of 1e15 MMD minted, $0 held). Refuter agreed with no objection; no reader
    correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable cSigner recovered by ecrecover with no ERC-1271 path or setter; claim is live; no other card."
  claims: "4a598dc91f5aed4f076c255a965420b164b9caa2b4125a08acb165ee1100921e"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable cSigner recovered by ecrecover with no ERC-1271 path or setter; claim is live; no other card."
  claims: "4a598dc91f5aed4f076c255a965420b164b9caa2b4125a08acb165ee1100921e"
related: []
---

## What happens

MaskDAO is an ERC-20 token; claim mints tokens to a caller with a signature from one fixed signer key. If that key's account takes real code, recovery returns nothing and claims revert; claimants cannot make it vouch, so about half the supply stays unminted. An EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xfc2b5505ac58aee767df08284deb711518f80738#code) recovers the signer with ecrecover and requires it to equal the immutable cSigner; no function replaces it.
- [The signer](https://etherscan.io/address/0x0a6e88bf53d2a658580273f771f1ee2df3a82a4d) has no code at the block and a nonce of 0.
- [The token](https://etherscan.io/address/0xfc2b5505ac58aee767df08284deb711518f80738#code) has minted 166.55 billion of its 1 quadrillion MMD cap through claim, so claims have run and about half the cap remains.

## Reviewer notes

### Mechanism

MaskDAO (MaskDAO.sol, lines 953-1002) is an ERC-20 token whose only signature-gated function is claim (lines 983-1001). claim reads amount from the low 248 bits of amountV and v from its top byte (lines 985-986), adds a 5% inviter bonus when inviter is non-zero (lines 988-990), requires _totalSupply + amount + inviteAmount <= MAX_SUPPLY (lines 991-992) and minted(msg.sender) == 0 (line 993), hashes (MINT_CALL_HASH_TYPE, msg.sender, amount) (line 994), requires ecrecover(digest, v, r, s) == cSigner (line 995), then sets _totalSupply and mints to msg.sender and inviter (lines 996-1000). cSigner is an address public immutable (line 981) set in the constructor (lines 971, 976); no function writes it, and the contract is not a proxy and has no upgrade function. The compiled ecrecover call forwards all gas; when the precompile returns no address the output word stays zero and claim reverts with "MaskDAO: Invalid signer". Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so once cSigner's account takes real code every claim reverts; only the signer's own code could vouch in the same transaction, and the claimants who send claim do not run it. At the block cSigner has no code and nonce 0; totalSupply is 500,166,550,001,050 MMD against MAX_SUPPLY 1,000,000,000,000,000, so about half the cap remains claimable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the contract has no isValidSignature selector and claim calls ecrecover directly (line 995).
- Ruled out: A way to replace the signer: cSigner is immutable (line 981), assigned only in the constructor (line 976); the contract is not a proxy and has no upgrade function.
- Ruled out: A signer already holding code: cSigner has no code at the block and nonce 0.
- Ruled out: A closed path: totalSupply is above the constructor's 500 trillion MMD and below MAX_SUPPLY, so claim has minted and stays open.
- Ruled out: A direct mint without the signature: the only _mint and _mintInvite calls are the constructor's allocations (lines 972-974) and claim (lines 997, 999).
- Ruled out: A fixed-gas recovery: the source fixes no gas amount and the compiled ecrecover call forwards all gas.
- Ruled out: A signature checked after others relied on it: claim checks it in the same call that mints.
- Ruled out: An empty answer taken as a match: cSigner is non-zero, so a zero recovery fails the require.
- Ruled out: Covered by the amended text: no. The key is fixed in the code, replaceable only by a new deployment; claimants who submit its signature cannot make it vouch (PQ-17 rulings of 2026-12-19, #3442 and #3437).
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
