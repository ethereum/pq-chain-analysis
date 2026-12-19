---
id: bendzulla-219f76e1-signed-shortcut-lost
format: 2
title: Bendzulla holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code; the relayed path stops and a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  name: Bendzulla
  code: verified
  code_url: https://etherscan.io/address/0x219f76e12af773fe28f94a6e294201c2e200fb69#code
  copies: 2
  family: efc0eed053d58d3779d2cb195a7c5963
  upgradeable: 'no'
  admin: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Bendzulla's holder whose account will take real code to transfer, approve or burn directly; the relayed
  path stops.
evidence_level: source
checks:
- id: erc721
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/Bendzulla.sol
  line: 6
  has: contract Bendzulla is TTTERC721BaseRoyalties {
  says: Bendzulla is the collection contract, built on the TTT ERC-721 base
  for:
  - what
- id: erc721-base
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/ttt/TTTERC721BaseRoyalties.sol
  lines:
  - 17
  - 19
  has: contract TTTERC721BaseRoyalties is ContextMixin, ERC721Enumerable
  says: the base contract inherits ERC721Enumerable, an ERC-721 implementation
  for:
  - what
- id: supply
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists at the block
  for:
  - evidence-3
  - what
- id: token-1
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  says: token 1 is held by the contract owner account
  for:
  - evidence-3
  - what
- id: owner
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: owner()(address)
  is: '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  says: the contract owner is the account that holds token 1
  for:
  - evidence-3
  - what
- id: holder-code
  code: '0xada17e16bf96e5525a18c777cf2b737fa9379859'
  is: empty
  says: the holder and owner account has no code at the block
  for:
  - evidence-3
- id: recover
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: signer == ecrecover(
  says: verify compares the recovered address with the named signer through ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 47
  - 50
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires a valid signature from the named userAddress
  for:
  - evidence-1
  - what
- id: relay
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/opensea/NativeMetaTransaction.sol
  lines:
  - 61
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the meta-transaction calls this contract with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/opensea/ContextMixin.sol
  lines:
  - 6
  - 21
  has: if (msg.sender == address(this))
  says: on a self-call the sender is read from the last 20 bytes of calldata
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/ttt/TTTERC721BaseRoyalties.sol
  lines:
  - 179
  - 181
  has: return ContextMixin.msgSender();
  says: _msgSender returns the appended holder on a self-call and msg.sender otherwise
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 150
  - 159
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom is public and takes the caller through _msgSender()
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 112
  - 122
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve is public and checks the caller through _msgSender()
  for:
  - action
  - evidence-2
  - what
- id: burn
  source: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  file: contracts/lib/ttt/TTTERC721BaseRoyalties.sol
  lines:
  - 98
  - 104
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: burn is public and checks the caller through _msgSender()
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  is: 0x
  says: the token holder transfers token 1 from its own address with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: approve(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  is: 0x
  says: the token holder approves an operator from its own address with no signature
  for:
  - action
  - evidence-2
  - what
- id: direct-burn
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: burn(uint256)()
  args:
  - 1
  from: '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  is: 0x
  says: the token holder burns token 1 from its own address with no signature
  for:
  - action
  - evidence-2
  - what
- id: other-reverts
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'ERC721: caller is not token owner nor approved'
  says: another account cannot transfer token 1 directly
  for:
  - evidence-2
  - what
- id: meta-reverts
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)()
  args:
  - '0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Signer and signature do not match
  says: a relayed call with an invalid signature reverts
  for:
  - notes
- id: meta-runs
  call: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xAB08CB1c4B374d6FcB1c4678F01D8B129F58E08F'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x4bab267a46efaee1159ba31edebdb63921d348aa74e0f8b22976653bdeaaa250'
  - '0x18eb9725c6c21e7849dd7266855383f2de57853a19bac6298da0cee69f6e18fd'
  - 27
  from: '0x000000000000000000000000000000000000bEEF'
  is: 0x
  says: a relayer's valid meta-transaction from a test account runs setApprovalForAll as that account
  for:
  - action
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x219f76e12af773fe28f94a6e294201c2e200fb69'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-219f76e1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bendzulla ERC-721 at 0x219f76e12af773fe28f94a6e294201c2e200fb69: executeMetaTransaction recovers
    an ECDSA signature with ecrecover against the named user and then self-calls with the user address appended,
    which _msgSender reads as the acting holder (NativeMetaTransaction.sol, ContextMixin.sol). A valid relayed call
    runs setApprovalForAll as the named holder and an invalid signature reverts. Direct transferFrom, approve and
    burn calls from the holder succeed, so a holder whose account takes real code loses only the relayed path; an
    EIP-7702 delegation keeps working. LOW -> INFORMATIONAL PQ-19, liveness. totalSupply is 1, owner is 0xaDa17E16bf96e5525A18C777Cf2b737Fa9379859
    (no code at the block), the contract is not a proxy, holds no ETH, and has no ERC-1271 selector or fixed-gas
    recovery. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: executeMetaTransaction recovers an ECDSA signature against the named user and self-calls with the user address appended, direct transfer/approve/burn use _msgSender, the collection has one token held by a code-less owner, and no ERC-1271 or fixed-gas path exists."
  claims: "53ed5243b07d8bc56c6014a89db1e7120214936673cee188c638d4f0c2a90527"
related: []
---

## What happens

Bendzulla is an ERC-721 collection with one token, held by its owner account. A relayer can run a holder's transfer, approval or burn on the holder's ECDSA signature. A holder whose account takes real code loses the relayed path; direct calls still work, and an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x219f76e12af773fe28f94a6e294201c2e200fb69#code) checks a meta-transaction signature with ecrecover against the named user and runs it as that user.
- [Transfer, approval and burn](https://etherscan.io/address/0x219f76e12af773fe28f94a6e294201c2e200fb69#code) take the holder from the caller, so a holder can call them directly without a signature.
- [The collection](https://etherscan.io/address/0x219f76e12af773fe28f94a6e294201c2e200fb69#readContract) has one token, held by its owner account, which has no code.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds a MetaTransaction from the user's nonce, the named userAddress and the caller's functionSignature, requires verify(userAddress, ...) (lines 47-50) and increments the nonce. verify (lines 90-106) requires a non-zero signer and returns whether ecrecover of the EIP-712 typed hash equals that signer. executeMetaTransaction then calls this contract with the functionSignature and the user address appended (lines 61-64). TTTERC721BaseRoyalties._msgSender() returns ContextMixin.msgSender() (lines 179-181), which reads the last 20 bytes of calldata when msg.sender is the contract itself and msg.sender otherwise (ContextMixin.sol, lines 6-21), so the relayed call acts as the named user. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so verify fails for that user. ERC-721 transferFrom and approve (ERC721.sol, lines 150-159 and 112-122) and burn (TTTERC721BaseRoyalties.sol, lines 98-104) are public and take the holder from _msgSender(), so a direct call from the holder's account still works; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not an implementation or retired copy: the collection itself, with one token minted and held by the owner account (erc721, supply, token-1, owner).
- Ruled out: Not a stored-key or fixed-signer pattern: the recovered address is compared with the userAddress argument the caller names, not a stored key (require, recover).
- Ruled out: Not an exit that needs the signature: transferFrom, approve and burn are public and take the holder from _msgSender(); direct calls from the holder succeed and another account's call reverts (transfer, approve, burn, direct-transfer, direct-approve, direct-burn, other-reverts).
- Ruled out: No ERC-1271 path: verify calls only ecrecover and never calls the signer (recover).
- Ruled out: No fixed gas limit: the source uses Solidity's ecrecover builtin, not a fixed-gas call; nothing breaks at activation for accounts with no code (recover).
- Ruled out: No fault usable today: executeMetaTransaction requires a valid signature from the named user; an invalid one reverts and a valid one runs as the signer (require, meta-reverts, meta-runs).
- Ruled out: No change path: not a proxy, and the code has no upgrade function (no-proxy, no-upgrade, no-upgrade2).
- Ruled out: The holder account has no code at the block (holder-code); an EIP-7702 delegation still recovers under EIP-8151 (eip).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a migration notice, a signed path beside a direct call, with nothing locked (eip, direct-transfer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
