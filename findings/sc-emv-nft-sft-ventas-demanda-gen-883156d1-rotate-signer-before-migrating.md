---
id: sc-emv-nft-sft-ventas-demanda-gen-883156d1-rotate-signer-before-migrating
format: 2
title: Bot-signed shop actions stop if the bot key account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks while the bot key stays a plain account; the owner can store a fresh key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  name: SC_EMV_NFT_SFT_Ventas_Demanda_Gen
  code: verified
  code_url: https://etherscan.io/address/0x883156d1b19672a0f2e0623c130e24014be9e267#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the owner store a fresh bot key and switch the bot to it before the current key's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 201
  - 206
  has: ECDSA.tryRecover(h, signature)
  says: the bot's ticket signature is recovered with ECDSA
  for:
  - justification
  - what
- id: match
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 204
  - 205
  has: firmante == bot, "Firma invalida"
  says: the signature is accepted only when it recovers the stored bot key
  for:
  - evidence-1
  - what
- id: botvar
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 171
  - 174
  has: function _botDeLaTienda() internal view returns (address) { require(_botAddress != address(0), "Falta el
    bot"); return _botAddress; }
  says: the signature must come from the bot address stored in the contract
  for:
  - evidence-1
  - what
- id: setgate
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 430
  - 432
  has: function ponerClavePublicaDelBot(address bot) external { _requireOwner(); require(bot != address(0), "Clave
    publica invalida");
  says: only the owner can replace the bot key, and an empty key is refused
  for:
  - action
  - what
- id: setstore
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 433
  - 434
  has: emit botCambiado(_botAddress, bot); _botAddress = bot;
  says: replacing the key stores the new one and emits the key-changed event
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 163
  - 165
  has: require(msg.sender == _owner, "Solo owner");
  says: the owner guard reverts for any caller but the stored owner
  for:
  - action
- id: getter
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 437
  - 440
  has: function getClavePublicaDelBot() external view returns (address)
  says: the public getter returns the same stored bot address
  for:
  - notes
- id: buy
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 605
  - 605
  has: _exigirTicket(BUY_NFT_TAG, name, expectedNonce, centavos, sigNonce, colBuySigNonce[caller], signature);
  says: buying a piece requires the bot's signature over the ticket
  for:
  - what
- id: renew
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 640
  - 640
  has: _exigirTicket(RENEW_NFT_TAG, name, nonce, centavos, sigNonce, renewSigNonce[msg.sender], signature);
  says: renewing a piece requires the bot's signature too
  for:
  - what
- id: mint
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 619
  - 621
  has: emit piezaCreada(caller, sftNonce, tokenId, caduca); _mint(caller, tokenId, 1, "");
  says: a purchase mints the piece to the buyer
  for:
  - what
- id: ticket
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 223
  - 225
  has: bytes memory m = abi.encodePacked(tag, address(this), msg.sender);
  says: the signed ticket binds the action to this contract and the caller
  for:
  - notes
- id: nonceage
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 211
  - 213
  has: require(nowMs <= sigNonce + SIG_MAX_AGE_MS, "Firma caducada");
  says: a ticket signature expires five minutes after its timestamp
  for:
  - notes
- id: eip191
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 203
  - 203
  has: bytes32 h = MessageHashUtils.toEthSignedMessageHash(keccak256(msg_));
  says: the signed message is the EIP-191 personal-sign hash of the ticket
  for:
  - notes
- id: pausefn
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 405
  - 415
  has: function reanudarTienda() external { _requireOwner(); _paused = false;
  says: the owner can pause and unpause the shop
  for:
  - notes
- id: getname
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 53
  - 53
  has: contract SC_EMV_NFT_SFT_Ventas_Demanda_Gen is ERC1155, ReentrancyGuard {
  says: the verified source names the contract and its ERC-1155 base
  for:
  - name
- id: ethout
  source: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  file: src/SC_EMV_NFT_SFT_Ventas_Demanda_Gen.sol
  lines:
  - 736
  - 737
  has: function retirarEth(uint256 amount) external nonReentrant { _requireOwner();
  says: only the owner can withdraw the contract's ETH
  for:
  - notes
- id: gettercall
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: getClavePublicaDelBot()(address)
  is: '0xa883fe5ef026a724a47bfab89afc83f0cbb92e9e'
  says: the bot key stored at the review block
  for:
  - evidence-2
- id: slot8
  storage: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  slot: '8'
  is: '0x000000000000000000000000a883fe5ef026a724a47bfab89afc83f0cbb92e9e'
  says: the stored bot key sits in storage slot 8
  for:
  - notes
- id: ownercall
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: getOwner()(address)
  is: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  says: the owner who can replace the bot key
  for:
  - notes
- id: ownerprop
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: getOwnerPropuesto()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership handover is pending
  for:
  - notes
- id: treasurycall
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: getTreasury()(address)
  is: '0x19ddf99df64af9fcdb6c35219000c822f875a5a1'
  says: the treasury that receives the sale proceeds
  for:
  - notes
- id: ownercode
  code: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - notes
- id: botcode
  code: '0xa883fe5ef026a724a47bfab89afc83f0cbb92e9e'
  is: empty
  says: the bot key is a plain account, not a contract
  for:
  - justification
- id: botnonce
  nonce: '0xa883fe5ef026a724a47bfab89afc83f0cbb92e9e'
  is: 0
  says: the bot key account has never sent a transaction
  for:
  - notes
- id: codesize
  code: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  is: contract
  bytes: 24189
  says: the address holds 24,189 bytes of runtime code
  for:
  - notes
- id: pausedcall
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: isPaused()(bool)
  is: true
  says: the shop is paused at the review block
  for:
  - what
- id: pausebuy
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: buyNft(address,string,uint256,uint64,bytes)
  args:
  - '0x883156d1b19672a0f2e0623c130e24014be9e267'
  - modelo
  - 1
  - 1
  - 0x
  reverts_with: Contrato pausado
  says: buying, called at the block, stops on the pause first
  for:
  - notes
- id: pauserenew
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: renovarNft(uint256,string,uint64,bytes)
  args:
  - 1
  - modelo
  - 1
  - 0x
  reverts_with: Contrato pausado
  says: renewing, called at the block, also stops on the pause first
  for:
  - notes
- id: setterguard
  call: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: ponerClavePublicaDelBot(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000099'
  reverts_with: Solo owner
  says: an account other than the owner cannot replace the key
  for:
  - notes
- id: settertx
  tx: '0x94a8b387782be76c18587cce28f922c52cfbfcc24ffea43d1fbe1587e3434818'
  to: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  ok: true
  says: the owner's key-replacement transaction succeeded
  for:
  - evidence-2
- id: keyevent
  logs: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  topic: '0xa3189d6fe37c751479f0f7663a51b711b357cb81676d3c5e235751c696dae470'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26210437
  to: 26210437
  count: 1
  has: '0x000000000000000000000000a883fe5ef026a724a47bfab89afc83f0cbb92e9e'
  says: one key-changed event in that block, from an unset key to today's key
  for:
  - evidence-2
- id: noerc1271a
  selector: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 signature check exists in the code
  for:
  - what
- id: noerc1271b
  selector: '0x883156d1b19672a0f2e0623c130e24014be9e267'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 signature check exists in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-883156d1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SC_EMV_NFT_SFT_Ventas_Demanda_Gen, an ERC-1155 shop (verified source, cached as unverified in
    the dossier but now verified — hence a confirmed card from source checks): buyNft and renovarNft require an
    ECDSA signature that recovers to the owner-stored bot key in slot 8 (setter ponerClavePublicaDelBot, owner-gated;
    a real owner transaction installed the current key from unset weeks before the block), with no ERC-1271 ask.
    Correcting the old note''s placement: the stored key is a bot signer, not the owner. Re-rated LOW to INFORMATIONAL:
    PQ-17 migration notice — both actions fail once the bot key''s account takes real code (the same as it never
    signing again), until the owner stores a fresh key; an EIP-7702 delegation keeps working. Dormancy stated: the
    shop is paused at the block (owner-liftable with reanudarTienda), both signed actions were shown live to revert
    ''Contrato pausado'' before the signature check; 0 ETH, no proxy, no copies, no replay. Author and refuter agree
    (26 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and node reads: buy/renew need a signature recovering to the owner-set bot key (204-205, 430-434); no ERC-1271 path; fits PQ-17; no duplicate filed."
  claims: "84c9d28ec19a7ed2fe50ea38bf72d86b1a2bc42025c9ff4132961971ce2fde3f"
related: []
---

## What happens

Buying or renewing a piece needs the bot's signature. The signature must recover to the stored bot key, which only the owner replaces. Once that key's account takes real code, both actions fail until a fresh key is stored; an EIP-7702 delegation keeps working. The shop is paused at the block.

## Evidence

- The [verified source](https://etherscan.io/address/0x883156d1b19672a0f2e0623c130e24014be9e267#code) requires each signature to recover to the stored bot key, else reverts 'Firma invalida'.
- The owner's [transaction](https://etherscan.io/tx/0x94a8b387782be76c18587cce28f922c52cfbfcc24ffea43d1fbe1587e3434818) to this contract succeeded, and its block holds one key-changed event, from an unset key to the key stored today.

## Reviewer notes

### Mechanism

buyNft (line 580) and renovarNft (line 628) are the only paths that verify a signature: both call _exigirTicket (line 219), which builds the ticket (tag BUY_NFT_V4 or RENEW_NFT_V1, this contract, the caller, the chain tag, the model name, the model nonce, the price in cents, the price version and sigNonce) and calls _verificarFirmaDelBot (line 201). That loads _botAddress through _botDeLaTienda (line 171, which refuses an unset key), hashes the ticket with the EIP-191 personal-sign prefix (line 203), recovers it with ECDSA.tryRecover (line 204) and requires the signer to equal the stored bot address, else 'Firma invalida' (line 205). The sigNonce is a millisecond timestamp that must exceed the caller's last one and stay within five minutes (lines 208-214). The setter ponerClavePublicaDelBot (line 430) is guarded by _requireOwner (line 163, 'Solo owner'), refuses the zero key, stores the new key and emits botCambiado. A purchase mints the piece against the ETH paid at the Chainlink rate and forwards the price to the treasury (lines 604-623); a renewal extends the piece's expiry (lines 628-648); the owner can withdraw the contract's ETH (line 736). Storage slot 8 holds _botAddress: the getter reads it, the setter writes it, and the owner's real transaction installed today's key from an unset one. At the review block the shop is paused, no ownership handover is pending, the owner and the bot key are plain accounts, and the bot key has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer whose account has code: the final and legacy isValidSignature selectors are absent from the runtime code, and the recovered address is compared with the stored bot key directly.
- Ruled out: The fixed-gas recovery issue does not apply: OpenZeppelin's recover calls the precompile with all remaining gas, and the dossier lists no replay of any transaction of this family.
- Ruled out: The trusted key is not the owner: the comparison target is _botAddress (slot 8), a separate variable only the owner sets; the owner guard protects the setter, not the signature check.
- Ruled out: Nothing re-checks a stored signature later: the ticket is verified inside the same call that acts, and the code has a single ECDSA recovery call site.
- Ruled out: The pause does not close the path for good: pausarTienda and reanudarTienda are live owner functions, so the dormancy is reversible.
- Ruled out: The sender's gas limit is not the failing check here: no transaction of this contract is in the study's replay table, so no PQ-18 card is proposed beside this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
