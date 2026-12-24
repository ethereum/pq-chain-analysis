---
id: fracturedapesnft-2d4eba7c-fixed-signer
format: 2
title: FracturedApes presale minting stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  name: FracturedApesNFT
  code: verified
  code_url: https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd5d436317591659f1c0801ebe5cae27eecc9ff08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Have the signer's holder keep that account free of real code, or keep presale off with setOnlyWhitelisted(false).
evidence_level: source
checks:
- id: recover-sig
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 705
  has: address signer = messageHash.recover(signature);
  says: each presale signature is recovered with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 707
  has: require(signer == _signer, "Invalid whitelist signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 293
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: empty-recover
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  lines:
  - 294
  - 296
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery becomes an invalid-signature error
  for:
  - justification
  - what
- id: revert-msg
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 147
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovery is empty
  for:
  - what
- id: presale-mod
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 1510
  has: isValidWhitelistSignature(signature)
  says: presaleMint applies the whitelist-signature modifier
  for:
  - evidence-1
  - what
- id: presale-mode
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 1513
  has: require(onlyWhitelisted, "Public mode is active");
  says: presaleMint only runs while onlyWhitelisted is true
  for:
  - notes
- id: signer-decl
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 696
  has: address internal _signer;
  says: the signer is an internal storage variable
  for:
  - evidence-2
  - what
- id: signer-write
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  lines:
  - 698
  - 700
  has: constructor(address signer) { _signer = signer; }
  says: the signer is written in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-ctor
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  line: 1491
  has: Whitelisted(0x61D81fc1B6979BB9ABe8A0375f3AA43791236c60)
  says: the contract constructor fixes the signer to 0x61d8...6c60
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  slot: '0x7'
  is: '0x00000000000000000000000061d81fc1b6979bb9abe8a0375f3aa43791236c60'
  says: storage slot 7 holds the signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x61d81fc1b6979bb9abe8a0375f3aa43791236c60'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: total-supply
  call: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  fn: totalSupply()(uint256)
  is: 270
  says: 270 NFTs are minted at the block
  for:
  - what
- id: max-supply
  call: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  fn: maxSupply()(uint256)
  is: 10000
  says: the collection cap is 10,000
  for:
  - what
- id: paused
  call: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
  - what
- id: only-whitelisted
  call: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  fn: onlyWhitelisted()(bool)
  is: false
  says: public mint mode is on and presale mode is off at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  fn: owner()(address)
  is: '0xd5d436317591659f1c0801ebe5cae27eecc9ff08'
  says: the owner at the block is 0xd5d4...ff08
  for:
  - action
  - evidence-3
  - what
- id: owner-live
  nonce: '0xd5d436317591659f1c0801ebe5cae27eecc9ff08'
  says: the owner account has sent 207 transactions and is live
  is: 207
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0xd5d436317591659f1c0801ebe5cae27eecc9ff08'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: set-whitelisted
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  lines:
  - 1614
  - 1616
  has: function setOnlyWhitelisted(bool _state) public onlyOwner
  says: the owner can switch presale mode on or off
  for:
  - action
  - evidence-3
  - what
- id: owner-only
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  lines:
  - 425
  - 427
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions require the owner to call
  for:
  - notes
- id: mint-public
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: FracturedApesNFT.sol
  lines:
  - 1522
  - 1524
  has: function mint(uint256 _mintAmount) public payable mintCompliance(_mintAmount) { require(!paused, "The contract
    is paused!"); require(!onlyWhitelisted, "Presale mode is active");
  says: public mint needs no signature and runs when presale mode is off
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  is: 0
  says: the contract's ETH balance at the block is 0
  for:
  - notes
- id: signer-nonce
  nonce: '0x61d81fc1b6979bb9abe8a0375f3aa43791236c60'
  is: 0
  says: the signer account has never sent a transaction at the block
  for:
  - notes
- id: who-sends
  source: '0x2d4eba7c029078a70b82ae87d42fd97e48784a96'
  file: 'FracturedApesNFT.sol'
  line: 1519
  has: '_mintLoop(msg.sender, _mintAmount);'
  says: 'presaleMint gives the result to its sender, who brings the signature'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d4eba7c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The row moves from rotate-signer-before-migrating to fixed-signer (PQ-17) because the presale signer
    is written only in the constructor and the contract is not a proxy, so no function or upgrade can replace it.
    The study filed the row LOW; a migration notice is INFORMATIONAL, and the refuter agreed on every part: no setter,
    initializer or upgrade exists, the signer has no code, and there is no ERC-1271 path. The presale is off at
    the block but the live owner can reopen it with setOnlyWhitelisted. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: lines 705-707 match the recovered signer to _signer, written only in the constructor (slot 7 read); presale is off and the live owner can switch it."
  claims: "1b224ad56cb4eefd97aaab70e295662739471762ec1845f2946ce1305b7c0313"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "c4740ee088a1ae7c0a4ebfa9046e20b5eaa05e222deff6f877277aa2233c637b"
related: []
---

## What happens

Presale minting needs a signature from one signer key set at deployment, with no way to change it. 270 of 10,000 NFTs are minted and public minting is enabled; presale is off, but the owner can switch back. If the signer's account takes real code, presale fails. Minters can't make the key vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x2d4eba7c029078a70b82ae87d42fd97e48784a96#code) recovers each presale signature with ECDSA and requires the stored signer.
- The stored signer [0x61d8…6c60](https://etherscan.io/address/0x61d81fc1b6979bb9abe8a0375f3aa43791236c60) is set in the constructor; no function can replace it.
- The [owner](https://etherscan.io/address/0xd5d436317591659f1c0801ebe5cae27eecc9ff08) can switch presale on or off; public minting is open now.

## Reviewer notes

### Mechanism

presaleMint (FracturedApesNFT.sol lines 1506-1520) carries the isValidWhitelistSignature modifier (Whitelisted, lines 703-709): it hashes the ASCII of msg.sender with the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA (line 705), which calls ecrecover (line 293), and requires the recovered address to equal _signer (line 707). _signer is an internal storage variable (line 696) written only in the constructor (line 699), called with 0x61D81fc1B6979BB9ABe8A0375f3AA43791236c60 (line 1491); the verified source mentions _signer only at lines 696, 699 and 707, and the contract is not a proxy and has no upgrade path. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts with "ECDSA: invalid signature" (lines 294-296 and 147) and presaleMint fails for every signature. At the block totalSupply is 270 of maxSupply 10,000, paused is false and onlyWhitelisted is false, so presaleMint stops at line 1513; the owner 0xd5d436317591659f1c0801ebe5cae27eecc9ff08 (an account without code, nonce 207) can call setOnlyWhitelisted(true) (lines 1614-1616) to reopen it. Public mint() and ownerMint need no signature. Minters can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither the final selector 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the runtime code; the modifier only calls ECDSA.recover.
- Ruled out: A setter for the signer (the old row's rotation premise): the verified source mentions _signer only at lines 696, 699 and 707, only the constructor (line 699) writes it, and the contract is not a proxy and has no upgrade path.
- Ruled out: The key already being a contract: 0x61d81fc1b6979bb9abe8a0375f3aa43791236c60 has no code and has sent no transaction at the block.
- Ruled out: A path closed for good: onlyWhitelisted is false now, but the owner (an account without code, nonce 207) can call setOnlyWhitelisted(true) to reopen presale.
- Ruled out: A break with nobody migrating: the recovery forwards all gas (no fixed gas amount), and the dossier holds no replays, traces or recoveries for this code.
- Ruled out: A second signed path: isValidWhitelistSignature is used only by presaleMint (lines 703 and 1510); public mint, ownerMint and mintForAddress need no signature.
- Ruled out: A direct path for the same presale mint: presaleMint is the only function using the whitelist signature, so a buyer cannot mint in presale mode without it.
- Ruled out: Value at stake: the contract's ETH balance is 0 at the block (Multicall3 getEthBalance).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
