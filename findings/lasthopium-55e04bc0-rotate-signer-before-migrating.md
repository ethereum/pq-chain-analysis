---
id: lasthopium-55e04bc0-rotate-signer-before-migrating
format: 2
title: LastHopium private-sale signer keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signer moving its account to real code breaks this; the owner can replace the key first, and
  the sale is closed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  name: LastHopium
  code: verified
  code_url: https://etherscan.io/address/0x55e04bc088f75d7079b8f4cafebebe374218dabd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79c2c9f483f81d00ed5242be0a0afd3343287d6a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace any signer key with setSigner before its holder moves that account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1834
  - 1841
  has: return hash.recover(signature);
  says: the private mint's signature is recovered with OpenZeppelin ECDSA over the minter's address
  for:
  - evidence-1
  - justification
  - what
- id: compare-silver
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1707
  - 1709
  has: require(recover == _300SilverSigner, "Address not whitelisted for this sale distribution");
  says: the recovered address must equal the stored silver signer
  for:
  - evidence-1
  - what
- id: compare-bronze
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  line: 1719
  has: require(recover == bronzeSigner,
  says: the bronze private mint compares with its own stored key
  for:
  - evidence-1
  - what
- id: compare-gold
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  line: 1728
  has: require(recover == goldSigner,
  says: the gold private mint compares with its own stored key
  for:
  - evidence-1
  - what
- id: empty-recovery
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 835
  - 838
  has: address signer = ecrecover(hash, v, r, s);
  says: a recovery that returns no address is turned into InvalidSignature
  for:
  - what
- id: throws
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  line: 691
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the mint
  for:
  - what
- id: setter
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1844
  - 1849
  has: function setSigner(address __300SilverSigner, address _bronzeSigner, address _goldSigner) public onlyOwner
  says: the owner replaces all three signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: owner()(address)
  is: '0x79C2C9F483F81d00Ed5242Be0A0Afd3343287D6A'
  says: the account that can call setSigner
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x79c2c9f483f81d00ed5242be0a0afd3343287d6a'
  is: empty
  says: the owner is an account, not a contract
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x79c2c9f483f81d00ed5242be0a0afd3343287d6a'
  is: 151
  says: the owner has sent 151 transactions
  for:
  - evidence-2
- id: silver-key
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: _300SilverSigner()(address)
  is: '0xA58c2C658a179E5F5DC5B3AC1B304f1FD08a4C67'
  says: the silver private-sale key is set at the block
  for:
  - what
- id: bronze-key
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: bronzeSigner()(address)
  is: '0x7667cFFc6a4c0D9C1D1CB242017A0045B22EB387'
  says: the bronze private-sale key is set at the block
  for:
  - what
- id: gold-key
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: goldSigner()(address)
  is: '0x2d4da6c90F7Eb8598eF3593e7A0D0c097B063EEa'
  says: the gold private-sale key is set at the block
  for:
  - what
- id: closed
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: privateSale()(bool)
  is: false
  says: the private sale is closed at the block
  for:
  - evidence-3
  - justification
  - what
- id: mint-closed
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: privateMintBronze(uint16,bytes,bool)()
  args:
  - 1
  - 0x
  - false
  reverts_with: Private Minting is paused
  says: a private mint reverts at the block because the sale is closed
  for:
  - what
- id: reopen
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: setPrivateSale(bool)()
  args:
  - true
  from: '0x79c2c9f483f81d00ed5242be0a0afd3343287d6a'
  is: 0x
  says: a call from the owner to reopen the private sale succeeds
  for:
  - evidence-3
  - justification
  - what
- id: not-owner
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: setPrivateSale(bool)()
  args:
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can reopen the private sale
  for:
  - evidence-3
  - what
- id: reopen-lines
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1892
  - 1894
  has: function setPrivateSale(bool _state) public onlyOwner
  says: the sale switch is restricted to the owner
  for:
  - action
  - evidence-3
  - what
- id: public
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1655
  - 1659
  has: function mintBronze(uint16 _mintAmount, bool _stake) external payable whenNotPaused whenNotPausedPublic
  says: the public mint takes no signature
  for:
  - notes
- id: hash
  source: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  file: LastHopium.sol
  lines:
  - 1825
  - 1826
  has: keccak256(abi.encodePacked(minter))
  says: the signed hash covers the minter's address, not the caller's signature
  for:
  - notes
- id: used
  tx: '0x4894bf74ae02b67843f980ffbdae80a0ab1ef30f645a5fe363b9529246a63b53'
  to: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  ok: true
  says: a real private-mint transaction at this address succeeded
  for:
  - notes
- id: selector
  selector: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: privateMintBronze(uint16,bytes,bool)
  absent: false
  says: the private mint function is in the running code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: staking
  call: '0x55e04bc088f75d7079b8f4cafebebe374218dabd'
  fn: staking()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the staking contract the mints may call is unset at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55e04bc0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LastHopium''s three private-sale mints recover the signer with OZ ECDSA and require it to equal one
    of the stored keys (_300SilverSigner, bronzeSigner, goldSigner); setSigner is owner-only and the owner is a
    live EOA (nonce 151). INFORMATIONAL, PQ-17: nothing fails unless a signer''s account takes real code, and the
    owner can replace it first. The private sale is closed at the block and the owner can reopen it, so the path
    is dormant rather than dead; public mints take no signature. The address holds 0 ETH and no project is named.
    Refuter agreed, re-running the three keys and the reopen simulation.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The three private-sale mints recover the signer with OZ ECDSA and require one of the stored keys, which setSigner replaces for the owner; the private sale is closed and the owner can reopen it. PQ-17 and INFORMATIONAL fit."
  claims: "bef65df0f7b09aaa291dee48468673b846ba20097d2b2150f371d99833f96002"
related: []
---

## What happens

Private-sale mints here need an ECDSA signature from one of three stored signer keys. A signer whose account takes real code stops being recognised, so private mints revert until the owner replaces that key. The private sale is closed at this block; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x55e04bc088f75d7079b8f4cafebebe374218dabd#code) recovers each private-mint signature with ECDSA and requires it to equal the stored signer.
- `setSigner`, callable only by the owner, replaces all three keys; the [owner](https://etherscan.io/address/0x79C2C9F483F81d00Ed5242Be0A0Afd3343287D6A) is an account that has sent 151 transactions.
- The private sale is [closed at this block](https://etherscan.io/address/0x55e04bc088f75d7079b8f4cafebebe374218dabd#readContract); a call from the owner to reopen it succeeds.

## Reviewer notes

### Mechanism

Each private mint (privateMintSilver_300, privateMintBronze, privateMintGold, lines 1707-1733) calls recoverSignerAddress(msg.sender, signature): it hashes keccak256(abi.encodePacked(minter)) under the eth_sign prefix (hashTransaction, lines 1825-1831) and recovers the signer with OpenZeppelin ECDSA (line 1840). It then requires the recovered address to equal its stored key: _300SilverSigner (line 1709), bronzeSigner (line 1719), goldSigner (line 1728). OpenZeppelin's tryRecover turns an empty ecrecover into InvalidSignature (lines 835-838) and recover reverts on it (line 691), so a signer whose account has real code reverts the mint. setSigner (lines 1844-1849, onlyOwner) replaces all three keys. At block 26,438,999 privateSale is false, so all three private mints revert at whenNotPausedPrivate; setPrivateSale (lines 1892-1894, onlyOwner) reopens it, and a call from the owner succeeds. The public mints (lines 1655-1671) take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another way for a signer with code: none. The only recovery is OpenZeppelin ECDSA in recoverSignerAddress (lines 1834-1841), and the three private mints are its only callers.
- Ruled out: Path closed for good: no. privateSale is false at the block, but setPrivateSale from the owner succeeds and reverts for a stranger, so a live owner can reopen the sale.
- Ruled out: The minter's own account: the hash covers the minter's address (line 1826) but the signature comes from the signer and the caller is never compared, so a buyer whose account takes real code can still call directly.
- Ruled out: A direct path at the private price: none. The public mints (lines 1655-1671) need no signature but sell at the public prices.
- Ruled out: A fixed gas amount on the way to ecrecover: none in the source (line 835 is a plain ecrecover call, which Solidity gives all gas), and the dossier holds no replay of this address that fails under the change.
- Ruled out: The signed path was used: transaction 0x4894bf74ae02b67843f980ffbdae80a0ab1ef30f645a5fe363b9529246a63b53 (block 15,049,581) called this address and succeeded, and its input starts with 0x8751c672, privateMintBronze's selector.
- Ruled out: What the address holds: 0 ETH at the block (Multicall3 read); the tool reads no priced tokens, so whose funds the value is stays empty.
- Ruled out: Contracts this one calls on these paths: only the staking contract, and it is unset (address zero) at the block, so no outside code takes part in the signature check.
- Ruled out: The study's trace window shows 123 recoveries in February 2022 that returned the three stored signer addresses (a lead, not re-run here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
