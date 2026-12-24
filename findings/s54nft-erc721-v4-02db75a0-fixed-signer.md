---
id: s54nft-erc721-v4-02db75a0-fixed-signer
format: 2
title: Magical Ticket's signed sales stop if its moderator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed purchase or mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  name: s54nft_erc721_v4
  code: verified
  code_url: https://etherscan.io/address/0x02db75a06e9fd84dcd77731838ada5737afecd04#code
  copies: 4
  family: 3fd236b76ac07ab025ea9620773f2092
  upgradeable: 'no'
  admin: '0x1f7290c912b10eb2a4b958dadb5fe32e8e6d9f92'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
unfixed: third-party
action: Keep moderator 0x355e…6d06 free of real code (an EIP-7702 delegation keeps working), or deploy a collection
  with a replaceable signer.
evidence_level: source
checks:
- id: mod-slot
  storage: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  slot: '0x9'
  is: '0x000000000000000000000100355e175199064947ca73118f5969703d395c6d06'
  says: slot 9 holds the moderator 0x355e175199064947ca73118f5969703d395c6d06 in its low 20 bytes (the two bools
    are packed above it)
  for:
  - action
  - what
- id: creator-slot
  storage: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  slot: '0x8'
  is: '0x0000000000000000000000001f7290c912b10eb2a4b958dadb5fe32e8e6d9f92'
  says: slot 8 holds the creator, the value owner() returns, which fixes the declaration order of slot 9
  for:
  - notes
- id: owner
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: owner()(address)
  is: '0x1f7290c912b10eb2a4b958dadb5fe32e8e6d9f92'
  says: owner() returns the creator, 0x1f7290c912b10eb2a4b958dadb5fe32e8e6d9f92
  for:
  - notes
- id: supply
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: supply()(uint256)
  is: '1000'
  says: 1,000 tokens have been minted
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: maxSupply()(uint256)
  is: '1000'
  says: the supply cap is 1,000
  for:
  - evidence-3
  - what
- id: buy-needs-sig
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: buy(address,uint256,address,address,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 999999999
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  reverts_with: Not allowed
  says: buy with a signature that is not the moderator's reverts Not allowed, so the signature gate runs at the
    block
  for:
  - evidence-1
  - what
- id: buy-empty-sig
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: buy(address,uint256,address,address,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: invalid signature length
  says: a caller other than the moderator is sent to the signature check
  for:
  - notes
- id: moderator-direct
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  data: '0x062e8e90000000000000000000000000a474aed706f38b083faf4b4c461dfe0c2c3e6d9000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001997f510a21eba28a21d3597cdd94dd24282120d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x355e175199064947ca73118f5969703d395c6d06'
  says: the same buy call sent from the moderator's address returns without a signature and without reverting
  for:
  - action
  - justification
- id: owner-transfer
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  data: '0x23b872dd000000000000000000000000a474aed706f38b083faf4b4c461dfe0c2c3e6d9000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  from: '0xa474aeD706F38b083fAf4B4C461dFE0C2C3e6D90'
  says: the owner of token 1 transfers it with no signature and no payment
  for:
  - what
- id: mint-capped
  call: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: mintToken(address,string[],uint256[],address,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - []
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 1
  - 0x
  reverts_with: Max supply reached
  says: mintToken reverts on the supply cap before anything else can mint
  for:
  - what
- id: mod-code
  code: '0x355e175199064947ca73118f5969703d395c6d06'
  is: empty
  says: 'the moderator''s account has no code: an ECDSA key controls it'
  for:
  - action
  - justification
  - what
- id: self-code
  code: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  is: contract
  bytes: 14324
  says: the address runs its own code, not a proxy or a delegation, so nothing can be upgraded
  for:
  - action
- id: no-setmod
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: setModerator(address)
  absent: true
  says: the runtime code has no setModerator(address) function
  for:
  - action
  - evidence-2
  - justification
- id: no-changemod
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: changeModerator(address)
  absent: true
  says: the runtime code has no changeModerator(address) function
  for:
  - evidence-2
- id: no-updatemod
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: updateModerator(address)
  absent: true
  says: the runtime code has no updateModerator(address) function
  for:
  - evidence-2
- id: no-setsigner
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner(address) function
  for:
  - evidence-2
- id: no-setmaxsupply
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: setMaxSupply(uint256)
  absent: true
  says: the runtime code has no setMaxSupply(uint256) function, so the cap cannot be raised
  for:
  - what
- id: no-1271
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so a signer with code is never asked
  for:
  - notes
- id: no-1271-legacy
  selector: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature selector either
  for:
  - notes
- id: gas-all
  bytecode: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  has: 60019060a0016020604051602081039080840390855afa
  says: the one recovery is a STATICCALL to the precompile at 0x01 that forwards all gas, so no fixed gas amount
    is in the code
  for:
  - notes
- id: src-mod
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: 54nft_erc721_v4.sol
  line: 50
  has: moderator           = setModerator;
  says: the moderator is written once, in the constructor
  for:
  - evidence-2
  - justification
  - what
- id: src-buy
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: 54nft_erc721_v4.sol
  line: 286
  has: require(verifyBuy(moderator, from, tokenid, reciver, payToken, payAmount, nonce, data), "Not allowed");
  says: buy checks the signature against the moderator and reverts Not allowed otherwise
  for:
  - evidence-1
  - what
- id: src-bypass
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: 54nft_erc721_v4.sol
  line: 284
  has: if(msg.sender != moderator){
  says: only a call from the moderator itself skips the signature check
  for:
  - what
- id: src-recover
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: verifySignature.sol
  line: 129
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with a plain ecrecover, with no code check and no ERC-1271
  for:
  - evidence-1
  - what
- id: src-verifybuy
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: verifySignature.sol
  line: 104
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address is compared with the signer argument, the moderator
  for:
  - what
- id: src-cap
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: 54nft_erc721_v4.sol
  line: 206
  has: require(supply + (count - 1) < maxSupply, "Max supply reached");
  says: mintToken stops once supply reaches maxSupply
  for:
  - what
- id: src-mint
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: 54nft_erc721_v4.sol
  line: 216
  has: require(verifyMint(moderator, reciver, payToken, payAmount, optionalURI, optionalId, nonce, data), "Not allowed");
  says: the mint side checks the same moderator key, but its cap is reached
  for:
  - notes
- id: who-sends
  source: '0x02db75a06e9fd84dcd77731838ada5737afecd04'
  file: '54nft_erc721_v4.sol'
  line: 284
  has: 'if(msg.sender != moderator){'
  says: 'everyone but the moderator has to bring the signature'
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
- who: r-02db75a0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: should be PQ-19 signed-shortcut-lost — the moderator can still do the same act by a
    direct buy call (the card''s own moderator-direct check), so ''Choosing between patterns'' step 3 does not give
    PQ-17, and PQ-17''s ''until the key is replaced'' is false because nothing replaces the key.; action: the team
    need not keep the moderator free of real code or deploy a new collection — the moderator can still sell by calling
    buy directly, with or without code at its address; the action should say th (the card was edited after this
    answer)'
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: s54nft_erc721_v4: moved from rotate-signer-before-migrating to fixed-signer (PQ-17). The moderator
    key that every buy''s signature must recover to is written once in the constructor (line 50) and no function
    writes it again (no setModerator, changeModerator, updateModerator or setSigner selector in 14,324 bytes of
    own code), and the address is not a proxy. The mint side is closed for good (supply and maxSupply both 1,000,
    mintToken reverts), so buy is the only signed path; it has no pause, window, cap or whitelist. The refuter read
    PQ-19 because the moderator can still buy directly, and I resolved that objection: the buyer does not sign,
    the moderator does, and the moderator''s direct buy is its own act, not the buyers'' path, so the service stops
    for everyone who depends on the key (verify_card.md''s PQ-17 rule). The card''s action already says to keep
    that account free of real code or deploy a collection with a replaceable signer, not to replace a key nothing
    can replace. The moderator 0x355e...6d06 is a live EOA with no code, owners can still transfer, so impact is
    liveness. Refuter''s other points needed no change: the moderator''s direct way in is in ruled_out.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buy recovers the signature and requires the moderator (line 286), the moderator is written once in the constructor with no setter and no proxy, the mint is closed at 1,000 of 1,000, and the moderator is a live EOA with no code. The moderator's direct buy is its own act, not the buyers' path, so the loss falls on everyone who depends on the key's signatures: PQ-17 fixed-signer with a migration notice, and the action says keep the account free of real code or deploy a replaceable-signer collection."
  claims: "a2a51f5c7e27215c88f0f9cb2791929810eaa2130fd424c39d4eb0ffe00f3d04"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers need the key's signature and lose the signed purchase or mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "fda45d3dbffc8e8055f8d8d9eafeb7c2ce3f67385a236e3151f2e7ea7d4076a2"
related: []
---

## What happens

A sale moves a token from its owner to a buyer when a signature recovers to the moderator, fixed at deployment. Minting has reached its 1,000-token cap. If the moderator's account takes real code, buyers and sellers lose that path and can't make it vouch; owners can still transfer.

## Evidence

- [buy](https://etherscan.io/address/0x02db75a06e9fd84dcd77731838ada5737afecd04#code) recovers the signature with ecrecover and reverts "Not allowed" unless it is the moderator's (line 286).
- The [constructor](https://etherscan.io/address/0x02db75a06e9fd84dcd77731838ada5737afecd04#code) sets the moderator once (line 50); no function writes it again, and the code has no setModerator function.
- The collection has minted its whole supply: [supply and maxSupply](https://etherscan.io/address/0x02db75a06e9fd84dcd77731838ada5737afecd04#readContract) both return 1,000 at block 26,438,999.

## Reviewer notes

### Mechanism

buy (54nft_erc721_v4.sol line 284) skips the signature only when msg.sender is the moderator; every other caller must pass verifyBuy(moderator, from, tokenid, reciver, payToken, payAmount, nonce, data) on line 286, which hashes those fields under the eth_sign prefix and compares recoverSigner(...) (verifySignature.sol line 104) with the stored moderator; recoverSigner is a plain ecrecover (line 129), with no code check and no ERC-1271. mintToken checks verifyMint(moderator, ...) on line 216, but its cap is reached. moderator is written only in the constructor (line 50, the setModerator argument): no function assigns it, the runtime code has no setModerator, changeModerator, updateModerator or setSigner selector, and the address runs its own code, not a proxy, so neither the key nor the code can be replaced. At block 26,438,999 the moderator is 0x355e175199064947ca73118f5969703d395c6d06 (slot 9, low 20 bytes), an account with no code; supply() and maxSupply() both read 1000 and maxSupply has no setter, so mintToken reverts "Max supply reached". buy stays open: any other signature reverts "Not allowed", the same call from the moderator's address returns without one, and a token's owner can still transfer it directly. Buyers can't make the key vouch and the contract never calls it: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a setter for the moderator: the only assignment is the constructor (line 50), and the runtime code has no setModerator, changeModerator, updateModerator or setSigner selector (four selector checks).
- Ruled out: an upgrade path: the address runs 14,324 bytes of its own code, not a proxy or a delegation, and no function upgrades it.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and the check is recoverSigner(...) == _signer.
- Ruled out: the moderator's direct way in: a buy call from 0x355e…6d06 with no signature returns without reverting at the block.
- Ruled out: a lock on the tokens: a call from the owner of token 1 to transferFrom succeeds with no signature and no payment.
- Ruled out: a closing guard on buy: the function (lines 270-295) has no pause, window, cap or whitelist, and lognonce only refuses a nonce already used, so a voucher with a fresh nonce still passes.
- Ruled out: a fixed gas amount: the one recovery is a STATICCALL that forwards all gas to the precompile at 0x01 (bytecode check), so nothing fails on activation day with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
