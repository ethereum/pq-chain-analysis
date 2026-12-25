---
id: slotmachinespinner-fc1a32b0-fixed-signer
format: 2
title: Slot machine stops if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, players lose the spin and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  name: SlotMachineSpinner
  code: verified
  code_url: https://etherscan.io/address/0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc#code
  copies: 2
  family: af2113e5beff90662df77b46da1cd714
  upgradeable: 'no'
  admin: '0x42c3100c25322f5152e3c864c6856aa909064627'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or deploy a new contract with another key before it migrates.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  file: SlotMachineSpinner.sol
  line: 185
  has: require(ecrecover(hash, _v, _r, _s) == webAddress
  says: the recovered address must equal the stored webAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spin
  source: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  file: SlotMachineSpinner.sol
  line: 193
  has: mustSignWithECDSA(hash, _v, _r, _s)
  says: spin runs the signature check
  for:
  - evidence-1
  - what
- id: key
  source: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  file: SlotMachineSpinner.sol
  line: 164
  has: address private webAddress = 0x72cc1C4dE56D1cB8c1c35161798Ca289EA150741;
  says: the key is a private variable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyslot
  storage: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  slot: '0x1'
  is: '0x00000000000000000000000072cc1c4de56d1cb8c1c35161798ca289ea150741'
  says: the key is still set at the block
  for:
  - justification
  - what
- id: keycode
  code: '0x72cc1c4de56d1cb8c1c35161798ca289ea150741'
  is: empty
  says: the key's account has no code at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spinsel
  selector: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  fn: spin(bytes32,uint8,bytes32,bytes32)
  says: spin is in the runtime code
  for:
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: balcheck
  source: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  file: SlotMachineSpinner.sol
  line: 199
  has: address(this).balance >= msg.value * maximumMultiplier
  says: a spin needs the balance to cover the wager times the multiplier
  for:
  - what
- id: who-sends
  source: '0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc'
  file: 'SlotMachineSpinner.sol'
  line: 202
  has: 'require(msg.sender == tx.origin, ''only EOA can call this contract'');'
  says: 'any plain account can send spin with the signature'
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
- who: r-fc1a32b0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SlotMachineSpinner: spin accepts only an ECDSA signature from webAddress, set at deployment; the
    code writes only the owner slot, so nobody can replace it. Moved to fixed-signer (PQ-17, INFORMATIONAL). Dormant:
    holds 0 ETH, so the 60x balance check blocks every spin until funded. The refuter agreed on every part, including
    the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spin's modifier requires ecrecover == webAddress (line 185), a private key fixed at line 164 with no setter among the 10 runtime selectors; slot 1 holds it and the contract holds 0 ETH"
  claims: "c369e27d0c04969ab25e0dd78c29b3a6e94108f1a95b0307058928335f20f60d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: players need the key's signature and lose the spin; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "d4b4a53c18fb13f003680dc0ecd80605499126f18fbae0d0ec7b9c242cf43cc6"
related: []
---

## What happens

This slot machine runs a spin only with a signature from one key set at deployment, and no function replaces that key. If that account moves to real code, every spin fails. It holds no ETH today, so no spin passes its balance check until someone funds it. Players can't make the key vouch.

## Evidence

- [spin](https://etherscan.io/address/0xfc1a32b0159c5ca9a76e1f7617c68661bbd809cc#code) requires the recovered address to equal webAddress, a private address set at deployment with no setter.

## Reviewer notes

### Mechanism

spin (lines 190-232) runs the modifier mustSignWithECDSA (lines 184-187), which requires ecrecover(hash, v, r, s) to equal webAddress. webAddress is a private state variable initialised at line 164 to 0x72cc1c4de56d1cb8c1c35161798ca289ea150741 (storage slot 1 holds it at the block). The runtime code has ten selectors: spin, withdraw, getContractBalance, minimumWager, maximumWager, maximumMultiplier, owner, isOwner, renounceOwnership and transferOwnership; none writes webAddress, and the contract is not a proxy. spin also requires the balance to cover 60 times the wager (line 199); the contract holds 0 ETH at the block, so spins revert until someone sends ETH through the payable fallback. The key's account has nonce 0 and no code at the block, so it is presumed live. The owner (an account with nonce 447 and no code) can withdraw ETH without any signature (lines 148-153). Under the amended EIP-8151 only the key's own code could vouch for its signature. Players lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the key: mustSignWithECDSA compares ecrecover's result only (line 185).
- Ruled out: a setter for the key: no selector in the runtime code writes webAddress, so the row's old root issue (a replaceable key) is wrong; this is a fixed key.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards all gas.
- Ruled out: funds locked by the change: the owner's withdraw needs no signature, and the contract holds no ETH at the block.
- Ruled out: copies: the dossier lists none; the old row named one more address with this code, which I did not find or read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
