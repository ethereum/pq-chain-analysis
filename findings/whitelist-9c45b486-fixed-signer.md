---
id: whitelist-9c45b486-fixed-signer
format: 2
title: NFT whitelist mint stops if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  name: WhiteList
  code: verified
  code_url: https://etherscan.io/address/0x9c45b486fb155bd1c107086ae042ad51ca9be3cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x597befa1bef9b9c8c6a81a1e92163118a3e7ac96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signing key's account free of real code; this contract has no function to replace that
  key.
evidence_level: source
checks:
- id: recover
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2535
  has: return _publicKey == _hash.toEthSignedMessageHash().recover(_signature);
  says: matchSigner recovers the signature with ECDSA and compares it with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2398
  has: require(matchSigner(hash, signature), "Plz mint through website");
  says: the whitelist mint requires the signature to match the key
  for:
  - what
- id: keydecl
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2327
  has: address private _publicKey;
  says: the key is a private storage variable with no getter or setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyset
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2378
  has: _publicKey = _adminAddress;
  says: the constructor sets the key; it is the only line that writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyslot
  storage: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  slot: '0xa'
  is: '0x0000000000000000000000003df96349e76666a0a4672ae78833ab9d82d2049b'
  says: the whitelist key at the block is 0x3df96349e76666a0a4672ae78833ab9d82d2049b
  for:
  - action
- id: signercode
  code: '0x3df96349e76666a0a4672ae78833ab9d82d2049b'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: wlwindow
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  lines:
  - 2386
  - 2389
  has: block.timestamp <= roleMintConfig.saleEnd, "WL Sale not start!");
  says: the whitelist mint is open only between saleBegin and saleEnd
  for:
  - notes
- id: roleconf
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: roleMintConfig()(uint256,uint256,uint256,uint256)
  args: []
  is:
  - '1671625819'
  - '1703161819'
  - '50000000000000000'
  - '720'
  says: saleEnd is 1703161819, December 2023
  for:
  - notes
- id: wlcall
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: whiteListMint(uint256,string,bytes32,bytes)()
  args:
  - '1'
  - x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  reverts_with: WL Sale not start!
  says: at the block the whitelist mint reverts because its window has ended
  for:
  - notes
- id: setrole
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2507
  has: function setRoleMintConfig(RoleMintConfig memory _conf) public onlyOwnerOrOp {
  says: the owner or an operator can set a new whitelist window
  for:
  - notes
- id: owner
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: owner()(address)
  args: []
  is: '0x597befa1bef9b9c8c6a81a1e92163118a3e7ac96'
  says: the owner at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x597befa1bef9b9c8c6a81a1e92163118a3e7ac96'
  is: 9
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
- id: opconf
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: operateConfig()(uint256,uint256)
  args: []
  is:
  - '0'
  - '3'
  says: the stage (roleMint) is 3, the public stage
  for:
  - what
- id: saleactive
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: isSaleActive()(bool)
  args: []
  is: true
  says: the sale is active
  for:
  - what
- id: price
  storage: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  slot: '0xe'
  is: '0x00000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: the price slot (mintCost) holds 0.05 ETH
  for:
  - notes
- id: pubsrc
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2392
  has: require(operateConfig.roleMint==3 && block.timestamp >= roleMintConfig.saleBegin, "Public sale not start!");
  says: publicMint needs stage 3 and a past saleBegin, and no signature
  for:
  - evidence-2
  - what
- id: pubopen
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  data: '0x2db115440000000000000000000000000000000000000000000000000000000000000001'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: Insufficient funds!
  says: publicMint(1) with no payment passes the sale and stage checks and stops only on the price
  for:
  - what
- id: pubmint
  call: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  data: '0x2db115440000000000000000000000000000000000000000000000000000000000000001'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  says: with the price slot set to 0, publicMint(1) succeeds with no signature
  for:
  - what
- id: setop
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  line: 2516
  has: function setOperateConfig(OperateConfig memory _opConf) public onlyOwnerOrOp {
  says: the owner or an operator sets the stage
  for:
  - evidence-2
- id: cap
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: WhiteList.sol
  lines:
  - 2405
  - 2408
  has: roleMintConfig.maxPerAddr
  says: outside stage 3 a per-address cap applies; in stage 3 only a positive amount is required
  for:
  - notes
- id: no1271
  selector: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - notes
- id: who-sends
  source: '0x9c45b486fb155bd1c107086ae042ad51ca9be3cb'
  file: 'WhiteList.sol'
  line: 2400
  has: 'require(hashTransaction(_msgSender(), amount, nonce,operateConfig.nftType,operateConfig.roleMint) == hash,"Hash failed");'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-9c45b486, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, issue fixed-signer: WhiteList''s whitelist mint accepts only a plain ECDSA
    signature from a key the constructor sets and no function replaces; in stages 0-2, which the owner can set,
    it is the only sale.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: matchSigner (WhiteList.sol:2535) compares with _publicKey, written only in the constructor (2378); window closed but reopenable by setRoleMintConfig/setOperateConfig"
  claims: "f85d5797e8d20118649b267396f015e871dfd5995c16e01e0e01686a3183330e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers need the key's signature and lose the whitelist mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "cb986f4fd699fff1fc6cfeff37cbe1f282e67c04debe0626f97c908b53b97c02"
related: []
---

## What happens

Before its public stage, this NFT is sold only to buyers with an ECDSA signature from a key fixed at deployment. If that key's account takes real code, those mints fail. At the block the public stage is open and its mint needs no signature. Whitelisted buyers can't make the key vouch.

## Evidence

- [matchSigner](https://etherscan.io/address/0x9c45b486fb155bd1c107086ae042ad51ca9be3cb#code) compares the recovered address with a key set only in the constructor.
- [publicMint](https://etherscan.io/address/0x9c45b486fb155bd1c107086ae042ad51ca9be3cb#code) needs no signature but runs only in stage 3; the owner or an operator can set another stage.

## Reviewer notes

### Mechanism

whiteListMint (2440-2458) runs wlMintChecking (2386-2389: block time between saleBegin and saleEnd) and wlCheckSignature (2396-2401), which requires matchSigner (2534-2536): the ECDSA recovery of the eth-signed hash must equal the private _publicKey, written only in the constructor (2378). The key in slot 10 is 0x3df9...049b, no code. publicMint (2432-2438) needs no signature but publicMintChecking (2392) requires operateConfig.roleMint == 3. At the block the stage is 3, the sale active and saleBegin past: publicMint(1) with no payment reverts only 'Insufficient funds!' and succeeds with the price slot (14) overridden to 0. In stage 3 both mints share price and supply limit and neither has a per-address cap (2405-2406), and whiteListMint is closed (saleEnd December 2023). setOperateConfig (2516, owner or operator) can set stage 0-2, where publicMint reverts and whiteListMint is the only sale, with the per-address cap maxPerAddr (720). So the signed path is not a shortcut beside a direct path in every stage; it depends on the fixed key. Under the amended EIP-8151 only the key's own code could vouch for its signature. Whitelisted buyers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut with a direct path (signed-shortcut-lost): in stage 3 publicMint gives the same act without a signature, but in stages 0-2, which setOperateConfig (owner or operator) can set, publicMint reverts at line 2392 and whiteListMint is the only sale.
- Ruled out: an ERC-1271 or code-size path for the signer: matchSigner (2534-2536) only compares the recovered address with _publicKey; no isValidSignature selector in the code.
- Ruled out: a setter for the key: _publicKey is assigned only at line 2378 in the constructor; setOperator, setOperateConfig and setRoleMintConfig write other storage.
- Ruled out: the path closed for good: the whitelist window ended in December 2023, but setRoleMintConfig and setOperateConfig, callable by the owner (no code, nonce 9) or an operator, can reopen it.
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
