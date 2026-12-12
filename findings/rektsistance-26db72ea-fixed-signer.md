---
id: rektsistance-26db72ea-fixed-signer
format: 2
title: REKTSISTANCE mints stop if a signer's real code does not answer ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code that does not answer ERC-1271; no function replaces
  the keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  name: REKTSISTANCE
  project: rekt-collective
  code: verified
  code_url: https://etherscan.io/address/0x26db72ea136b4a37eec2fe29083023d79f206e26#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c5e6199a4734188ced0d52ef8d47e7bfacd9a77'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Have the two mint signer accounts stay free of real code, or take code that answers ERC-1271; no function
  replaces these keys.
evidence_level: source
checks:
- id: team
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 4
  has: THE REKTSISTANCE | PFP Collection by REKT Collective
  says: the verified source names the team, REKT Collective
  for:
  - project
- id: signers
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  lines:
  - 63
  - 64
  has: address whitelist_signer = 0x06bFE747812C699d2feC7FC6ee9551ed83EED7ef; address allowlist_signer = 0x91bd9465ffA3f26bafDD1109676596c0f6e1697E;
  says: both signers are set in their declarations at deployment; the source has no setter for either
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-rekt
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 127
  has: if ( isWhitelist ) return SignatureChecker.isValidSignatureNow( whitelist_signer, digest, signature );
  says: the whitelist signature is checked against whitelist_signer with SignatureChecker
  for:
  - evidence-1
  - what
- id: verify-allow
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 128
  has: else return SignatureChecker.isValidSignatureNow( allowlist_signer, digest, signature );
  says: the allowlist signature is checked against allowlist_signer with SignatureChecker
  for:
  - evidence-1
  - what
- id: mint-rekt
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 173
  has: require( _verify( _whitelistHash( msg.sender, _nftIndex ), _signature, true ), "Signature for REKTLIST is
    invalid." );
  says: rektlistmint requires the whitelist signer's signature over the caller and an index
  for:
  - evidence-1
  - what
- id: mint-allow
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 161
  has: require( _verify( _whitelistHash( msg.sender, _nftIndex ), _signature, false ), "Signature for allowlist
    is not valid." );
  says: allowlistmint requires the allowlist signer's signature over the caller and an index
  for:
  - evidence-1
  - what
- id: oz-version
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: SignatureChecker.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v4.7.1) (utils/cryptography/SignatureChecker.sol)
  says: the library is OpenZeppelin SignatureChecker 4.7.1
  for:
  - evidence-2
- id: ecdsa-first
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: SignatureChecker.sol
  lines:
  - 30
  - 33
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoError
    && recovered == signer) { return true; }
  says: ECDSA is tried first, with no look at the signer's code; a recovery that returns the signer is accepted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: SignatureChecker.sol
  lines:
  - 35
  - 40
  has: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector,
    hash, signature) );
  says: only when ECDSA does not return the signer is the signer's isValidSignature (ERC-1271) asked, with the full
    signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-revert
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery is the ecrecover precompile; an empty answer gives an error value, not a revert
  for:
  - what
- id: compliance
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  lines:
  - 184
  - 186
  has: require( ActiveContract, "You got REKT, we haven't started." );
  says: both signed mints run only while ActiveContract is true
  for:
  - evidence-3
  - what
- id: toggle
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  lines:
  - 144
  - 146
  has: function UnleashTheRektsistance() public onlyOwner { ActiveContract = !ActiveContract; }
  says: the owner switches ActiveContract on and off
  for:
  - evidence-3
  - what
- id: cap-rekt
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 171
  has: require( totalSupply() <= MAX_SUPPLY-_quantity, "The collection sold out." );
  says: rektlistmint runs only while the supply plus the quantity stays within MAX_SUPPLY
  for:
  - what
- id: cap-allow
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  line: 159
  has: require( totalSupply() <= (MAX_SUPPLY - REKTHOLDER_RESERVE)-_quantity, "The collection has been sold out."
    );
  says: allowlistmint runs only while the supply plus the quantity stays within MAX_SUPPLY less REKTHOLDER_RESERVE
  for:
  - notes
- id: withdraw
  source: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  file: REKTSISTANCE.sol
  lines:
  - 149
  - 154
  has: 'function REKT() public onlyOwner { ( bool os, ) = payable( owner() ) .call { value: address( this ) .balance
    }( "" );'
  says: ETH in the contract is mint fees, which the owner withdraws
  for:
  - whose
- id: active
  call: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  fn: ActiveContract()(bool)
  is: false
  says: the mint switch is off at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  fn: totalSupply()(uint256)
  is: 1208
  says: 1,208 tokens exist at the block, below the caps of 2,222 and 1,522
  for:
  - what
- id: cap
  call: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  fn: MAX_SUPPLY()(uint256)
  is: 2222
  says: the supply cap of rektlistmint is 2,222
  for:
  - what
- id: reserve
  call: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  fn: REKTHOLDER_RESERVE()(uint256)
  is: 700
  says: 700 are held back from allowlistmint, whose cap is therefore 1,522
  for:
  - notes
- id: owner
  call: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  fn: owner()(address)
  is: '0x9c5e6199a4734188ced0d52ef8d47e7bfacd9a77'
  says: the owner at the block, who switches the mint and withdraws the fees
  for:
  - evidence-3
  - what
  - whose
- id: wl-slot
  storage: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  slot: 9
  is: '0x00000000000000000000000006bfe747812c699d2fec7fc6ee9551ed83eed7ef'
  says: whitelist_signer in storage at the block is the address set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: al-slot
  storage: '0x26db72ea136b4a37eec2fe29083023d79f206e26'
  slot: 10
  is: '0x00000000000000000000000091bd9465ffa3f26bafdd1109676596c0f6e1697e'
  says: allowlist_signer in storage at the block is the address set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wl-code
  code: '0x06bfe747812c699d2fec7fc6ee9551ed83eed7ef'
  is: empty
  says: the whitelist signer's account holds no code at the block
  for:
  - what
- id: al-code
  code: '0x91bd9465ffa3f26bafdd1109676596c0f6e1697e'
  is: empty
  says: the allowlist signer's account holds no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26db72ea, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The REKTSISTANCE NFT mint accepts signatures from two signer keys set at deployment, checked with
    OpenZeppelin 4.x SignatureChecker (ECDSA first, ERC-1271 only after). Moved to fixed-signer and re-rated from
    LOW to INFORMATIONAL (PQ-17): no function replaces the keys, so a signer whose account takes code that does
    not answer ERC-1271 stops the mint. The mint is off at the block; the owner, a key with no code, can switch
    it on. The refuter agreed after one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: two fixed signers, ECDSA first then ERC-1271 (signers, ecdsa-first, erc1271); mint off, 1,208 minted, owner can switch it on (active, supply)"
  claims: "ab7a9549183e6d59476458d7ccf8cb630910cfa221ca135a227b24b0a3b0fa22"
related: []
---

## What happens

REKTSISTANCE mints only on a signature of one of two keys set at deployment; no function replaces them. If a signer's account takes real code, its mints stop unless that code answers ERC-1271; an EIP-7702 delegation still signs. The mint is off with 1,208 of 2,222 minted; the owner can switch it on.

## Evidence

- [rektlistmint and allowlistmint](https://etherscan.io/address/0x26db72ea136b4a37eec2fe29083023d79f206e26#code) each require a signature of a signer address set at deployment; the code has no function that changes either address.
- [The check](https://etherscan.io/address/0x26db72ea136b4a37eec2fe29083023d79f206e26#code) is OpenZeppelin SignatureChecker 4.7.1: ECDSA first; when that does not return the signer, it asks the signer's isValidSignature (ERC-1271).
- [UnleashTheRektsistance](https://etherscan.io/address/0x26db72ea136b4a37eec2fe29083023d79f206e26#code) lets the owner switch the mint on and off; it is off at the block.

## Reviewer notes

### Mechanism

rektlistmint (REKTSISTANCE.sol lines 170-183) and allowlistmint (158-168) run mintCompliance (184-188: ActiveContract, tx.origin == msg.sender), a supply check (171: totalSupply <= MAX_SUPPLY - quantity; 159: the same less REKTHOLDER_RESERVE), a once-per-index claim bit (172, 160), then require _verify over (caller, index) (173, 161), a limit of two per wallet (176, 164) and the fee. _verify (125-129) calls OpenZeppelin SignatureChecker 4.7.1 isValidSignatureNow with whitelist_signer or allowlist_signer, storage variables initialised at lines 63-64 (slots 9 and 10) that appear nowhere else. SignatureChecker (30-40) calls ECDSA.tryRecover and accepts when it returns the signer; otherwise it staticcalls the signer's isValidSignature(bytes32,bytes) and accepts the value 0x1626ba7e. ECDSA 4.7.3 (157-160) turns an empty recovery into an error value, not a revert. So under EIP-8151 a signer with real code signs here only if that code answers isValidSignature for the mint digest. Guards: ActiveContract is toggled by the owner (144-146); MAX_SUPPLY, REKTHOLDER_RESERVE and MaxPerWalletWL have no setter and the contract exposes no burn, so a cap once reached stays reached; the claim bits and per-wallet counts are private mappings and limit one index or wallet, not the path. At the block ActiveContract is false, so both mints are dormant, and the owner can switch them on; totalSupply is 1,208, below both caps (2,222 and 1,522). Both signer accounts hold no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through the ERC-1271 fallback (this author's first draft): SignatureChecker 4.7.1 tries ECDSA first and asks ERC-1271 only after it fails (lines 30-40), so a signer whose new code does not answer isValidSignature is refused: a notice, not a removal.
- Ruled out: a replaceable key, or the owner as signer (the old row): whitelist_signer and allowlist_signer appear only at lines 63, 64, 127 and 128; the owner's functions set the base URI, toggle the mint, withdraw ETH and hand over ownership.
- Ruled out: a direct path beside the signature: _mint and _safeMint are called only in the constructor (line 86) and the two signed mints (166, 181); neither the owner nor a signer's key mints by a direct call.
- Ruled out: a rated effect: Solidity's ecrecover and the ERC-1271 staticcall forward the remaining gas and the scan found no gas constant; the signature is used in the call that checks it; the dossier lists no replay.
- Ruled out: the tx.origin == msg.sender gate (line 186): not a loss by itself.
- Ruled out: an upgrade or copies: the tool reads the contract as not upgradeable; the dossier lists no proxy, copy or dependent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
