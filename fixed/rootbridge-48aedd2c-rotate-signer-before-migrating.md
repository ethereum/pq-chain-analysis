---
id: rootbridge-48aedd2c-rotate-signer-before-migrating
format: 2
title: Bridge withdrawals stop if the proof signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the admin can replace that key first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  name: RootBridge
  code: verified
  code_url: https://etherscan.io/address/0x80de143b84406037f9a385e0595a89d7ac1a8bda#code
  proxy_of: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  copies: 2
  family: b933a3557ef30456a849b3c13e9a66d2
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the proof signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  lines:
  - 2147
  - 2155
  has: return _proofSigner == ecrecover(
  says: verifyProof accepts a proof only when ecrecover returns the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  line: 2127
  has: require(verifyProof(proof, sigR, sigS, sigV), "Invalid proof signature");
  says: withdrawEther requires the signed proof
  for:
  - evidence-1
  - what
- id: balguard
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  line: 2140
  has: require(amount <= address(this).balance
  says: a withdrawal cannot exceed the contract's ETH balance
  for:
  - evidence-1
  - what
- id: pay
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  line: 2142
  has: payable(receiverAddress).transfer(amount);
  says: the withdrawal pays the receiver named in the proof
  for:
  - evidence-1
- id: setter
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  lines:
  - 2067
  - 2074
  has: function setSigner(address signer_) public only(DEFAULT_ADMIN_ROLE) {
  says: the admin role can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  line: 2107
  has: function depositEtherFor(address userAddress, uint256 amount) external override payable {
  says: anyone can deposit ETH
  for:
  - what
- id: fund
  source: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  file: RootBridge.sol
  line: 2048
  has: function fundEther() external payable only(FUNDER_ROLE) {
  says: a funder can add ETH
  for:
  - what
- id: signer
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  fn: signer()(address)
  args: []
  is: '0x41cc0a09704330f49e5770b813d5c452e69a768f'
  says: the stored proof signer at the block
  for:
  - what
- id: signercode
  code: '0x41cc0a09704330f49e5770b813d5c452e69a768f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  is: '0'
  says: the bridge holds no ETH at the block
  for:
  - what
- id: admincount
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the admin role has one member
  for:
  - action
- id: adminmember
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x51b63c9a3f274b868790af743aa148e320831e6d'
  says: the admin is 0x51b6...1e6d
  for:
  - action
  - evidence-2
- id: adminnonce
  nonce: '0x51b63c9a3f274b868790af743aa148e320831e6d'
  is: 140
  says: the admin has sent 140 transactions
  for:
  - evidence-2
- id: setok
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x51b63c9a3f274b868790af743aa148e320831e6d'
  is: 0x
  says: setSigner succeeds from the admin
  for:
  - action
  - evidence-2
  - justification
- id: setno
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'RootBridge: INSUFFICIENT_PERMISSIONS'
  says: setSigner reverts from anyone else
  for:
  - evidence-2
  - justification
- id: no1271
  selector: '0x80de143b84406037f9a385e0595a89d7ac1a8bda'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: funders
  call: '0x48aedd2cea0293cc35ddecb53cedd1d8f233656b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0914bb97ca83e85ef385857d9d418f187ff630589e0c9f44db92976d8e4519cb'
  is: '2'
  says: two accounts hold FUNDER_ROLE
  for:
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
- who: r-48aedd2c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RootBridge: withdrawEther pays only on an ECDSA proof from the one stored signer (code-less);
    the admin (live EOA) can replace it with setSigner; bridge holds 0 ETH, withdrawals dormant until deposits or
    funding. Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: withdrawEther requires verifyProof, whose ecrecover must equal _proofSigner (RootBridge.sol:2127,2147-2155). setSigner (line 2067) is admin-only; the checks and node reads match, and there is no ERC-1271 or other exit."
  claims: "1ae481ee454c93fb7f1d928c6381bc36ea7f4e272525d90982ff53bed4cf76c7"
related: []
---

## What happens

This bridge pays out an ETH withdrawal when one stored signer key signs its proof, checked with ECDSA. If that key's account moves to real code, withdrawals stop; an EIP-7702 delegation keeps working. It holds no ETH now, so withdrawals wait until someone deposits or a funder adds ETH.

## Evidence

- [withdrawEther](https://etherscan.io/address/0x80de143b84406037f9a385e0595a89d7ac1a8bda#code) pays out only if ecrecover returns the stored signer, and only up to the contract's ETH balance.
- [setSigner](https://etherscan.io/address/0x80de143b84406037f9a385e0595a89d7ac1a8bda#code) lets the admin, an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

The address is a UUPS proxy running RootBridge (0x80de...8bda). withdrawEther (lines 2126-2145) requires verifyProof (lines 2147-2155): ecrecover over the Ethereum-signed-message hash of keccak256(proof) must equal _proofSigner. It then decodes txnHash, receiver and amount from the RLP proof, rejects processed hashes, zero receivers, zero amounts and amounts above the contract's ETH balance (line 2140), and sends the amount with transfer. The signer at the block is 0x41cc...768f, an account with no code and nonce 0 (presumed live). setSigner (line 2067) is gated by DEFAULT_ADMIN_ROLE, whose one member is 0x51b6...1e6d, an account without code that has sent 140 transactions; a simulated setSigner from it succeeds and from another address reverts. The same role authorises upgrades (line 2039). ETH enters through depositEtherFor (public, line 2107) and fundEther (FUNDER_ROLE, line 2048); FUNDER_ROLE can also take ETH out with defundEther (line 2054) without the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or another path for a signer with code: verifyProof compares the ecrecover result with the stored signer and asks nothing else (lines 2147-2155); the ERC-1271 selector is absent from the implementation (check no1271).
- Ruled out: A path closed for good: the contract holds no ETH, so a withdrawal reverts at the balance guard, but depositEtherFor is open to anyone and fundEther to two FUNDER_ROLE accounts, so it can reopen at any time.
- Ruled out: A direct path for users: no function pays a receiver without the signed proof; defundEther pays only the calling funder.
- Ruled out: A fixed gas amount: ecrecover is called through Solidity with all gas forwarded, not a constant.
- Ruled out: The signer already having code: it has none at the block.
- Ruled out: The copy of the proxy code from the same deployer is a separate address with its own state; it is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
