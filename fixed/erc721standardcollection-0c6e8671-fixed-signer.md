---
id: erc721standardcollection-0c6e8671-fixed-signer
format: 2
title: Collection upgrades stop if the fixed upgrade key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the upgrade key's account takes real code; that key is written into the proxy and nothing
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  name: ERC721StandardCollection
  code: verified
  code_url: https://etherscan.io/address/0xe45e2871206f722ffffabb958933b240cdff564e#code
  proxy_of: '0xe45e2871206f722ffffabb958933b240cdff564e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Make any needed upgrade before the fixed upgrade key's account moves to real code; no function can replace
  that key.
evidence_level: source
checks:
- id: up-fn
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 426
  has: function upgradeTo(
  says: the proxy's upgrade function
  for:
  - upgradeable
  - what
- id: up-sender
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 434
  has: require(msg.sender == 0x037De5D8124C47FEaCAA4165501B394d4FFAea93);
  says: upgradeTo accepts only this fixed sender
  for:
  - evidence-1
  - upgradeable
  - what
- id: up-sig
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 438
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: upgradeTo requires an ECDSA signature of this fixed key, compared by address
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: up-set
  source: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  file: PDesignNFT.sol
  line: 440
  has: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
  says: after both checks upgradeTo writes the new implementation
  for:
  - action
  - justification
  - upgradeable
  - what
- id: sig-in-code
  bytecode: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  has: 1baad9bfa20eb279d2e3f3e859e3ae9dde666c52
  says: the upgrade key is a constant in the proxy's runtime code
  for:
  - action
  - justification
  - what
- id: sender-in-code
  bytecode: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  has: 037de5d8124c47feacaa4165501b394d4ffaea93
  says: the upgrade sender is a constant in the proxy's runtime code
  for:
  - what
- id: sig-code
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the upgrade key's account has no code at the block
  for:
  - action
  - what
- id: sig-nonce
  nonce: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: 0
  says: the upgrade key has never sent a transaction
  for:
  - notes
- id: sender-nonce
  nonce: '0x037de5d8124c47feacaa4165501b394d4ffaea93'
  min: 5
  says: the fixed sender is a key that has sent transactions
  for:
  - upgradeable
- id: owner
  call: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  fn: owner()(address)
  is: '0x037de5d8124c47feacaa4165501b394d4ffaea93'
  says: the fixed sender is also the collection's owner at the block
  for:
  - notes
- id: impl-slot
  storage: '0x0c6e86710c69feccecf99871834c987eed952ce6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e45e2871206f722ffffabb958933b240cdff564e'
  says: the implementation slot holds the implementation the constructor set
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c6e86710c69feccecf99871834c987eed952ce6'
  is: 0
  says: the collection holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c6e8671, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PDesign NFT proxy, second issue (verified): upgradeTo (PDesignNFT.sol lines 434-440) needs the fixed
    sender (the owner) and an ECDSA signature from a key written into the proxy''s code, no ERC-1271; no function
    replaces it (setAltSigner changes a separate signer). The key has no code and never sent a tx; no ETH, no minted
    tokens. Upgrades stop for good once that key takes real code. Candidate (who holds the key). PQ-17, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PDesign NFT proxy, second issue (verified): upgradeTo (PDesignNFT.sol lines 434-440) needs the fixed sender (the owner) and an ECDSA signature from a key written into the proxy's code, no ERC-1271;..."
  claims: "ef926ca79dcf333974251e500abbf9af7dbe0b8f0ed8ab5c632107b8869b5ced"
related:
- erc721standardcollection-0c6e8671-rotate-signer-before-migrating
---

## What happens

This NFT collection's proxy upgrades only when a fixed sender calls upgradeTo with an ECDSA signature of a key fixed in its code. If that key's account takes real code, upgrades stop for good; an EIP-7702 delegation keeps working. It holds no ETH and runs its original implementation.

## Evidence

- [upgradeTo](https://etherscan.io/address/0x0c6e86710c69feccecf99871834c987eed952ce6#code) requires a fixed sender and a signature recovered with ECDSA that equals a fixed address.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (PDesignNFT.sol) whose constructor set implementation 0xe45e2871206f722ffffabb958933b240cdff564e and ran init with alternate signer 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52. Its only upgrade path, upgradeTo (lines 426-445), requires msg.sender == 0x037de5d8124c47feacaa4165501b394d4ffaea93 (line 434), recovers an EIP-191 signature over (proxy, new implementation) with ecrecover and requires it to equal 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (line 438), then writes the implementation slot (line 440). Both addresses are constants in the proxy's runtime code, so neither setAltSigner nor transferOwnership in the implementation changes them, and an upgrade cannot replace the proxy's own upgradeTo. The sender check is a plain msg.sender comparison, which keeps working if the sender's account takes real code; the signature check fails once the signer's account has real code. At the block the sender is the owner (EOA, nonce 5), the signer is an EOA that has never sent a transaction (presumed live), and the implementation slot still holds the first implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: upgradeTo compares the recovered address only (line 438).
- Ruled out: another upgrade path: the implementation's only delegatecall is in the Address library (line 523) and its public functions do not reach it or write the EIP-1967 slot; the proxy has no other function that writes the slot.
- Ruled out: a fixed gas amount: upgradeTo calls ecrecover directly, which forwards all gas.
- Ruled out: the sender check breaking: it compares msg.sender, so the fixed sender can still call after its account takes real code.
- Ruled out: the signed sales of new tokens on this collection: a separate card (alternate signer, replaceable with setAltSigner).

### Questions

- Who holds the fixed upgrade key 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52 (it is also the collection's alternate signer; nothing on chain names its holder), and which team runs this collection?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
