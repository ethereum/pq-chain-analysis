---
id: nftimplementationv1-3-9f4292bd-signed-shortcut-lost
format: 2
title: Frogs in Disguise holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed signed calls stop for holders whose accounts take real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f4292bd05a5c89f007bdef3a95fc32bc1021b99'
  name: NFTImplementationV1_3
  code: verified
  code_url: https://etherscan.io/address/0x7bf55274bfc796014fa144cb46c4c534c983728f#code
  proxy_of: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe8e18e553dac32d73d434e15e6aaaf3e4d9bcfd5'
value:
  usd: 15
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Call transfers and approvals directly, not through executeMetaTransaction, once your account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: NativeMetaTransaction.sol
  lines:
  - 95
  - 103
  has: "signer ==\n      ecrecover("
  says: verify() accepts the signature only if ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: NFTImplementationV1_3.sol
  lines:
  - 295
  - 297
  has: return ContextMixin.msgSender();
  says: the sender the token functions see is the appended user on a relayed call
  for:
  - what
- id: transfer
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: ERC721Upgradeable.sol
  line: 165
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the sender, which on a direct call is the holder itself
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: ERC721Upgradeable.sol
  line: 145
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the approval for the sender, so a holder can call it directly
  for:
  - action
  - what
- id: no1271
  bytecode: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: name
  call: '0x9f4292bd05a5c89f007bdef3a95fc32bc1021b99'
  fn: name()(string)
  is: Frogs in Disguise
  says: the collection's on-chain name
  for:
  - what
- id: supply
  call: '0x9f4292bd05a5c89f007bdef3a95fc32bc1021b99'
  fn: totalSupply()(uint256)
  is: '9995'
  says: 9,995 tokens exist at the block
  for:
  - notes
- id: owner
  call: '0x9f4292bd05a5c89f007bdef3a95fc32bc1021b99'
  fn: owner()(address)
  is: '0x7b89337b918ab3bebdb894dc419ba3f30d35fea8'
  says: the collection's owner
  for:
  - notes
- id: admin-owner
  call: '0xe8e18e553dac32d73d434e15e6aaaf3e4d9bcfd5'
  fn: owner()(address)
  is: '0x7b89337b918ab3bebdb894dc419ba3f30d35fea8'
  says: the ProxyAdmin is owned by the same account
  for:
  - notes
- id: owner-live
  nonce: '0x7b89337b918ab3bebdb894dc419ba3f30d35fea8'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: withdraw
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: NFTImplementationV1_3.sol
  lines:
  - 97
  - 106
  has: payable(address(0x205280b55d6c18CF1AAbC9c3a4118e885C32dcFc))
  says: withdraw() sends the contract's ETH to two fixed team addresses
  for:
  - whose
- id: royalty
  source: '0x7bf55274bfc796014fa144cb46c4c534c983728f'
  file: NFTImplementationV1_3.sol
  line: 209
  has: receiver = address(this);
  says: royalties are paid to the contract itself
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f4292bd05a5c89f007bdef3a95fc32bc1021b99'
  is: '8008690000000000'
  says: the contract holds 0.00800869 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9f4292bd, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Frogs in Disguise NFT proxy (implementation NFTImplementationV1_3): executeMetaTransaction relays
    transfers and approvals only when ecrecover returns the holder, no ERC-1271, no pause, no fixed gas; direct
    transferFrom and approvals stay open, so a holder who migrates loses only the relayed shortcut: INFORMATIONAL
    migration notice (PQ-19), re-rated from LOW. whose is operator (withdraw pays two fixed team addresses). Author
    and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa (NativeMetaTransaction.sol 95-103), relay and msgsender show the relayed call runs as the ecrecover-checked user; transfer and approve show direct calls stay open (PQ-19)."
  claims: "96d083aa02000545ece56e03a605eb263dcc56eee60ca315e08ec8317e2b2c9b"
related: []
---

## What happens

Frogs in Disguise, an NFT collection, runs a holder's transfer or approval for a relayer when the holder signs it with ECDSA. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7bf55274bfc796014fa144cb46c4c534c983728f#code) runs a call as the named user only if ecrecover returns that user.

## Reviewer notes

### Mechanism

The proxy delegates to NFTImplementationV1_3. executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds the EIP-712 hash of (nonce, user, call data), requires verify() (lines 88-104: the user is not zero and equals ecrecover of the hash), bumps the nonce, then calls the contract itself with the user's address appended. msgSender() reads that appended address when the caller is the contract itself (ContextMixin), and _msgSender() returns it (implementation line 296), so ERC-721 transfers, approvals and burns run as the signer. The same functions check _msgSender() on a direct call, which is the caller. Under EIP-8151 ecrecover returns nothing for a signer with real code, so verify fails and the relayed call reverts; the direct call is unchanged. The contract has 9,995 tokens; owner() and the ProxyAdmin's owner are the same account, which has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify() has only ecrecover (lines 88-104), and the implementation's code lacks the isValidSignature selector 0x1626ba7e.
- Ruled out: an implementation used only behind proxies: this address is the proxy in use, with 9,995 tokens minted.
- Ruled out: a rated issue: the recovery is Solidity's ecrecover, which forwards all gas, and nothing fails here unless a holder's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
