---
id: nft721-be334099-rotate-signer-before-migrating
format: 2
title: NFT sale whitelist mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the whitelist signer's account takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  name: NFT721
  code: verified
  code_url: https://etherscan.io/address/0xbe33409915a5433416cb3f866f2dbe77d654d0ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29d0ee19ff4eac3bb80844ca066d20b815959485'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the whitelist signer with setWhitelist before its account takes real code; an EIP-7702 delegation
  keeps verifying.
evidence_level: source
checks:
- id: recover
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  line: 111
  has: address _signer_ = ecrecover( _digest_, proof_.v, proof_.r, proof_.s );
  says: the whitelist proof is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  line: 112
  has: return _signer_ == _adminSigner;
  says: the recovered address must equal the stored whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-private
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 461
  has: isWhitelisted( msg.sender, PRIVATE_SALE, alloted_, proof_, qty_ )
  says: mintPrivate requires a whitelist proof for the buyer
  for:
  - what
- id: mint-waitlist
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 488
  has: isWhitelisted( msg.sender, WAITLIST_SALE, alloted_, proof_, qty_ )
  says: mintWaitlist requires a whitelist proof for the buyer
  for:
  - what
- id: mint-claim
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 513
  has: isWhitelisted( msg.sender, CLAIM, alloted_, proof_, qty_ )
  says: claimDualSouls requires a whitelist proof for the buyer
  for:
  - what
- id: reject
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  lines:
  - 83
  - 97
  has: if ( ! _validateProof( account_, whitelistId_, alloted_, proof_ ) ) {
  says: a failed proof check reverts the whitelist allowance
  for:
  - what
- id: set-whitelist
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 827
  has: function setWhitelist( address adminSigner_ ) external onlyOwner {
  says: setWhitelist, onlyOwner, replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write-signer
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  lines:
  - 65
  - 67
  has: _adminSigner = adminSigner_;
  says: the setter writes the stored whitelist signer
  for:
  - evidence-2
- id: only-owner
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/EthereumContracts/contracts/utils/IOwnable.sol
  lines:
  - 38
  - 44
  has: if ( owner() != _sender_ ) {
  says: onlyOwner compares the caller with owner()
  for:
  - action
  - evidence-2
- id: owner
  call: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: owner()(address)
  is: '0x29d0ee19ff4eac3bb80844ca066d20b815959485'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x29d0ee19ff4eac3bb80844ca066d20b815959485'
  is: 22
  says: the owner account has sent 22 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  slot: 4
  is: '0x0000000000000000000000000b4ba612b42c76f602016be42d162066b70e4085'
  says: the whitelist signer stored in slot 4 at the block
  for:
  - evidence-3
- id: signer-code
  code: '0x0b4ba612b42c76f602016be42d162066b70e4085'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - evidence-3
- id: probe
  call: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: checkWhitelistAllowance(address,uint8,uint256,(bytes32,bytes32,uint8))(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 3
  - 10
  - - '0xe6e2a477d96838fa3e3cec1edf0b030836172e6ac7347c560d1de39d3e509b05'
    - '0x0657b1e5b8256698e863ff49b88ab264cfe40f47d756a79d8f19846829358d96'
    - 27
  override:
    '0xbe33409915a5433416cb3f866f2dbe77d654d0ac':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 10
  says: with slot 4 set to a test key, that key's whitelist signature is accepted
  for:
  - evidence-1
  - what
- id: probe-reject
  call: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: checkWhitelistAllowance(address,uint8,uint256,(bytes32,bytes32,uint8))(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 3
  - 10
  - - '0xe6e2a477d96838fa3e3cec1edf0b030836172e6ac7347c560d1de39d3e509b05'
    - '0x0657b1e5b8256698e863ff49b88ab264cfe40f47d756a79d8f19846829358d96'
    - 27
  reverts_with: '0xf9790dfd'
  says: with the stored signer set, a wrong proof reverts IWhitelistable_FORBIDDEN
  for:
  - what
- id: pause-state
  call: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: getPauseState()(uint8)
  is: 3
  says: getPauseState() is 3, the waitlist sale state
  for:
  - evidence-3
- id: supply
  call: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: supplyMinted()(uint256)
  is: 2
  says: two tokens have been minted
  for:
  - notes
- id: erc1271
  selector: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check selector in the runtime code
  for:
  - notes
- id: erc1271-legacy
  selector: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 signature check selector in the runtime code
  for:
  - notes
- id: impl-slot
  storage: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: beacon-slot
  storage: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: upgrade-to
  selector: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo selector in the runtime code
  for:
  - upgradeable
- id: upgrade-and-call
  selector: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall selector in the runtime code
  for:
  - upgradeable
- id: upgrade-sel
  selector: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  fn: upgrade(address,address)
  absent: true
  says: no upgrade selector in the runtime code
  for:
  - upgradeable
- id: mint-public
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 541
  has: function mintPublic( uint256 qty_ ) public payable validateAmount( qty_ ) isState( PUBLIC_SALE ) {
  says: mintPublic takes no signature proof and needs the public sale state
  for:
  - notes
- id: waitlist-const
  source: '0xbe33409915a5433416cb3f866f2dbe77d654d0ac'
  file: contracts/Asteria/NFT721.sol
  line: 149
  has: uint8 public constant WAITLIST_SALE = 3;
  says: the waitlist sale state value is 3
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-be334099, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): NFT721''s whitelist mints trust the stored
    _adminSigner (slot 4, 0x0b4ba612b42c76f602016be42d162066b70e4085), checked with ECDSA; if its account takes
    real code, whitelist mints revert until the live owner 0x29d0ee19... (no code, nonce 22) rotates it with setWhitelist.
    The contract is in waitlist state (3) with 2 tokens minted, the signer set and no code; mintPublic needs the
    public-sale state; no ERC-1271 path exists. A signer account taking real code stops recovering until replaced;
    an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show whitelist proof recovers ECDSA signer compared with stored _adminSigner; owner can setWhitelist; waitlist state; no ERC-1271."
  claims: "a9f830bda65b3ec3362783b911f7177843083f731b546c89b31cb3198658660d"
related: []
---

## What happens

Whitelist mints need an ECDSA signature over the whitelist id, allotted amount and buyer's account, recovering to the stored signer. If the signer's account takes real code, no signature recovers to it and those mints revert until the owner replaces the signer; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xbe33409915a5433416cb3f866f2dbe77d654d0ac#code) recovers each whitelist proof with ecrecover and compares it with the stored signer.
- setWhitelist replaces the signer and only the owner, [0x29d0…9485](https://etherscan.io/address/0x29d0ee19ff4eac3bb80844ca066d20b815959485), can call it; the owner is live at the block.
- The stored signer is [0x0b4b…4085](https://etherscan.io/address/0x0b4ba612b42c76f602016be42d162066b70e4085), an account with no code at the block; the sale is in its waitlist state.

## Reviewer notes

### Mechanism

The whitelist proof path is IWhitelistable_ECDSA._validateProof: it hashes abi.encode(whitelistId, alloted, account) and compares ecrecover(digest, v, r, s) with _adminSigner (lines 109-113). checkWhitelistAllowance reverts IWhitelistable_NOT_SET when _adminSigner is zero, IWhitelistable_CONSUMED when consumed >= alloted, and IWhitelistable_FORBIDDEN when the proof does not match (lines 83-97). The isWhitelisted modifier applies it to mintPrivate, mintWaitlist and claimDualSouls. _adminSigner is storage slot 4 (after _owner/_contractState packed in slot 2 and the empty proxyRegistries at slot 3); setWhitelist(address), onlyOwner, writes it through _setWhitelist. At block 26,438,999 the owner is 0x29d0ee19ff4eac3bb80844ca066d20b815959485 (nonce 22), getPauseState() is 3 (WAITLIST_SALE), supplyMinted() is 2, and slot 4 holds 0x0b4ba612b42c76f602016be42d162066b70e4085, an account with no code and nonce 0. Probe: with slot 4 overridden to a test key, checkWhitelistAllowance returns 10 for that key's signature over (3, 10, 0x…dEaD); without the override the same proof reverts 0xf9790dfd. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so once the signer's account takes real code every whitelist mint reverts until the owner calls setWhitelist. mintPublic has no signature check; the owner can also change the sale state with setPauseState.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the verified source has no isValidSignature, and the runtime code holds neither ERC-1271 selector.
- Ruled out: A fixed gas amount on the recovery: _validateProof calls ecrecover as a plain Solidity call and the source sets no gas; the dossier has no replay of this contract.
- Ruled out: A signature re-checked later after others relied on it: the proof is checked inside the same mint call and nothing stores it.
- Ruled out: A second recovery site or a caller-chosen key: ecrecover appears once and the compared value is the stored _adminSigner, not msg.sender or an argument.
- Ruled out: That the signer is unset or the contract dormant: slot 4 is nonzero, getPauseState() is 3 (WAITLIST_SALE), supplyMinted() is 2, and the owner has nonce 22.
- Ruled out: Copies: the dossier lists none; this address is the only one running this code.
- Ruled out: A direct mint path that replaces the whitelist: mintPublic takes no signature proof but runs only in PUBLIC_SALE (state 1); the owner can change the sale state, not the whitelist mints' need for a proof.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
