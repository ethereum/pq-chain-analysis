---
id: fishyfam-63fa29fe-rotate-signer-before-migrating
format: 2
title: FishyFam's presale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints need one stored key's signature; if that account takes real code they fail until the
  key is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  name: FishyFam
  code: verified
  code_url: https://etherscan.io/address/0x63fa29fec10c997851ccd2466dad20e51b17c8af#code
  copies: 1
  admin: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 214
impact: liveness
action: Replace the stored presale signer with setSigner before the account holding that key takes real code.
evidence_level: source
checks:
- id: mint-sig
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/FishyFam/FishyFam.sol
  line: 93
  has: verifySignature( quantity.toString(), signature );
  says: the presale mint checks a signature over the quantity
  for:
  - evidence-1
  - what
- id: presale-branch
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/FishyFam/FishyFam.sol
  lines:
  - 89
  - 94
  has: else if( isPresaleActive ){
  says: only the presale branch checks a signature; the mainsale branch takes none
  for:
  - evidence-1
  - what
- id: sale-revert
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/FishyFam/FishyFam.sol
  lines:
  - 95
  - 96
  has: revert( "Sale is not active" );
  says: with neither sale flag set the mint reverts
  for:
  - what
- id: setactive
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/FishyFam/FishyFam.sol
  lines:
  - 147
  - 149
  has: function setActive(bool isPresaleActive_, bool isMainsaleActive_) external onlyDelegates{
  says: the sale switches sit behind onlyDelegates
  for:
  - what
- id: recover
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/Blimpie/Signed.sol
  line: 32
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA, nothing else
  for:
  - what
- id: compare-key
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/Blimpie/Signed.sol
  line: 36
  has: return extracted == _signer;
  says: the recovered address must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 22
  - 24
  has: _signer = signer;
  says: setSigner writes the stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-owner
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner refuses every caller but the owner
  for:
  - action
- id: ecrecover
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover opcode, and a zero answer is an error
  for:
  - justification
  - what
- id: signer-key
  storage: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  slot: '0x0e'
  is: '0x29e8a58947e67c483cc7158b01639dffbf42fb4b'
  says: the key at the slot of _signer, the last declared variable, at the block
  for:
  - evidence-2
  - what
- id: secret
  storage: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  slot: '0x0d'
  is: '0x4c6f766520697320626c696e640000000000000000000000000000000000001a'
  says: the secret in the signed message is the short string 'Love is blind'
  for:
  - evidence-2
- id: signer-plain
  code: '0x29e8a58947e67c483cc7158b01639dffbf42fb4b'
  is: empty
  says: the stored key is an account with no code
  for:
  - notes
- id: signer-idle
  nonce: '0x29e8a58947e67c483cc7158b01639dffbf42fb4b'
  is: 0
  says: the stored key has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: owner()(address)
  is: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  min: 1
  says: the owner has sent a transaction, so it is live
  for:
  - notes
- id: owner-delegate
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: isDelegate(address)(bool)
  args:
  - '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  from: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  is: true
  says: the owner is a delegate, so onlyDelegates does not stop it
  for:
  - what
- id: reopen
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: setActive(bool,bool)()
  args:
  - true
  - false
  from: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  is: 0x
  says: the owner can turn the presale back on
  for:
  - what
- id: setter-call
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xe5c4151d4e737a5f0c9d3df213e0e6852a844bfe'
  is: 0x
  says: the owner can replace the stored key in the deployed code
  for:
  - action
  - justification
  - what
- id: setter-denied
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: a stranger cannot replace the stored key
  for:
  - notes
- id: presale-off
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: mainsale-off
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: isMainsaleActive()(bool)
  is: false
  says: the main sale is off at the block
  for:
  - what
- id: sig-ok
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  data: '0xdb7fd4080000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413a7f551b561177a1f85cfcd9ef9dad50585219fb1012e0f6c8ffc8c41b10ff9b47fe52d47dcfdb880f4d115e22e2225176ebb403656f73ea9535ad0ac987a31e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6bd7daaf761efbf08f61530741f443d28319e9a'
  is: 0x
  override:
    '0x63fa29fec10c997851ccd2466dad20e51b17c8af':
      state:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x4c6f766520697320626c696e640000000000000000000000000000000000001a'
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x00000000000000000000000029e8a58947e67c483cc7158b01639dffbf42fb4b'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000002710'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0x0000000000000000000000000000000000000000000000000000000000000015': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the sale stubbed on, the real presale signature is accepted while the stored key is set
  for:
  - evidence-2
- id: sig-key
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  data: '0xdb7fd4080000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000413a7f551b561177a1f85cfcd9ef9dad50585219fb1012e0f6c8ffc8c41b10ff9b47fe52d47dcfdb880f4d115e22e2225176ebb403656f73ea9535ad0ac987a31e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa6bd7daaf761efbf08f61530741f443d28319e9a'
  reverts_with: Signature verification failed
  override:
    '0x63fa29fec10c997851ccd2466dad20e51b17c8af':
      state:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x4c6f766520697320626c696e640000000000000000000000000000000000001a'
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000000000000000000000000000000000000000000002710'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000003'
        '0x0000000000000000000000000000000000000000000000000000000000000015': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'clearing the stored key makes the same call fail: the mint compares the recovered address with that slot'
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 entry point
  for:
  - notes
- id: real-mint
  tx: '0x2fbecdc9f2f8a6e5ebea33b76bf5f300a36d8f63ed9420350e362727806e8259'
  to: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  ok: true
  says: a presale mint of three tokens went through this contract
  for:
  - evidence-2
- id: in-use
  tx: '0x1b26945a2d640f9b899d1ae8e39190b59d97f535c4db41a02bf9c69ab7f25ef5'
  to: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  ok: true
  says: a token transfer called this contract on 2026-11-17
  for:
  - evidence-3
- id: supply
  call: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  fn: totalSupply()(uint256)
  is: 9999
  says: 9,999 tokens exist
  for:
  - evidence-3
  - what
- id: setmax
  source: '0x63fa29fec10c997851ccd2466dad20e51b17c8af'
  file: contracts/FishyFam/FishyFam.sol
  lines:
  - 160
  - 164
  has: MAX_SUPPLY = maxSupply;
  says: setMax lets the delegates raise the supply cap above what exists
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63fa29fe, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: FishyFam''s presale mint accepts only a signature from one stored key, _signer
    at slot 14, 0x29e8a58947e67c483cc7158b01639dffbf42fb4b (an EOA with nonce 0, presumed live), replaced only by
    setSigner, which is onlyOwner; the owner is a live EOA at 0xE5c4...4bfe. If the signer''s account takes real
    code, every presale mint reverts until the owner replaces the key. The signature proof is real: the presale
    mint 0x2fbecdc9... at block 14,084,061 recovers to the stored key, and the same calldata with the sale stubbed
    on fails once slot 14 is cleared. There is no ERC-1271 fallback (0x1626ba7e absent) and no direct call for the
    same act, so PQ-19 does not apply; only the presale branch checks a signature. Both sale flags read false at
    the block, but the owner can reopen with setActive and rotate with setSigner, so the path is dormant, not closed.
    The address is in use (9,999 tokens, a transferFrom at block 26,426,213, 214 calls in 90 days) and holds no
    ETH. The refuter agreed with no objection and re-ran the slot, the setter, the signature proof and the flags
    itself. The signer''s holder is unnamed, so the action is addressed to the owner who can replace it.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mint checks a signature only in the presale branch, Signed.verifySignature recovers with ECDSA and compares with _signer at slot 14 (0x29e8a589), setSigner is onlyOwner, no ERC-1271 selector is in the runtime, and the real presale mint of three tokens recovers to that key while clearing slot 14 makes the same call revert."
  claims: "04e3ea242bc36362b5ef3752279aec41c89243a9dc34b25346e17dfea5b0fb6d"
related: []
---

## What happens

FishyFam is an NFT collection; its presale mint needs one stored key's signature. If that key's account takes real code, its signature stops counting and every presale mint fails until the owner replaces it. Both sale flags read false, so the sale is closed; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0x63fa29fec10c997851ccd2466dad20e51b17c8af#code) checks the signature only while the presale is on, and accepts it only when it recovers to the key setSigner stores.
- [A presale mint of three tokens](https://etherscan.io/tx/0x2fbecdc9f2f8a6e5ebea33b76bf5f300a36d8f63ed9420350e362727806e8259) carried a signature that recovers to the stored key.
- The contract is in use: [a token transfer](https://etherscan.io/tx/0x1b26945a2d640f9b899d1ae8e39190b59d97f535c4db41a02bf9c69ab7f25ef5) called it in November 2026, and 9,999 tokens exist.

## Reviewer notes

### Mechanism

mint (FishyFam.sol:79-104) asks for a signature only in the presale branch (lines 92-93) and passes quantity.toString(). Signed.verifySignature (Signed.sol:39-42) hashes abi.encodePacked(address(this), msg.sender, the quantity string, _secret) (line 28), wraps it as an eth-signed message (line 32) and compares ECDSA.recover with _signer (line 36). _signer (Signed.sol:15) is written only by setSigner (lines 22-24, onlyOwner). Layout checked against the getters: slot 0 tokens.length = 9,999, slot 6 owner, slot 12 payees length 7, slot 13 _secret = 'Love is blind', so _signer, the last declared variable, is slot 14 = 0x29e8a58947e67c483cc7158b01639dffbf42fb4b. Tx 0x2fbecdc9... (block 14,084,061, from 0xa6bd..., 3 tokens) carries a signature over that hash that recovers to 0x29e8... (cast wallet verify --no-hash). The same calldata with the sale state stubbed on (price 0, presale on, secret and key in place) succeeds, and with slot 14 cleared it reverts 'Signature verification failed', so the path compares that slot. ECDSA.recover reverts when ecrecover returns 0 (ECDSA.sol:173-175), which is what a signer account with real code produces. The runtime code has no ERC-1271 selector. At the block both flags are false (slot 21's low bytes), so mint reverts 'Sale is not active'; setActive (lines 147-153, onlyDelegates) and setSigner stay open to the owner 0xE5c4151d4e737a5f0c9d3df213e0e6852a844bfe, an account with no code, nonce 1, and a delegate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the runtime code has no 0x1626ba7e selector and Signed.sol:31-41 compares only the ECDSA recovery with _signer; nothing asks the signer's account for a signature.
- Ruled out: A direct call doing the same act for the signer: a signature-free mint exists only in mainsale (FishyFam.sol:89-91), a phase the delegates switch on, and mintTo (line 116) is the team's own mint; neither lets the signer authorise a buyer's order without its signature.
- Ruled out: The path being closed for good: both flags are false at the block, but setActive is open to the owner (a delegate with nonce 1) and setMax can raise the 10,000 supply, so the sale can be reopened; the card states the dormancy.
- Ruled out: The address not being in use: 9,999 tokens exist, a transfer called it on 2026-11-17, and the 90 days to the block hold 214 calls.
- Ruled out: The stored key being a contract: it has no code and nonce 0, so it is a plain key; a key that never sent a transaction is presumed live.
- Ruled out: The signer being unset: slot 14 holds 0x29e8a58947e67c483cc7158b01639dffbf42fb4b at the block.
- Ruled out: A replay: the dossier lists none for this code family, and none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
