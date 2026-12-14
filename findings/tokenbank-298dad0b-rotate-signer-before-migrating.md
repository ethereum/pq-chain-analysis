---
id: tokenbank-298dad0b-rotate-signer-before-migrating
format: 2
title: TokenBank claims stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  name: TokenBank
  code: verified
  code_url: https://etherscan.io/address/0x298dad0b1fe7d059162ed6940ddd43c91d0e990c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the owner set a new signer with setSigner before the signer's account moves to real code.
evidence_level: executed
checks:
- id: same-code
  bytecode: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  has: a264697066735822122052a6de39528e996d2e71555fcde214d17844de9914d442d9d3ebdc0c1524b1c964736f6c63430008180033
  says: this address carries the compiler metadata hash of the verified TokenBank copy, so it runs the same source
    and build
  for:
  - evidence-1
  - name
  - what
- id: copy-meta
  bytecode: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  has: a264697066735822122052a6de39528e996d2e71555fcde214d17844de9914d442d9d3ebdc0c1524b1c964736f6c63430008180033
  says: the verified TokenBank copy carries the same metadata hash
  for:
  - evidence-1
- id: own-domain
  bytecode: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  has: abbb5c96bd8ed1f28afd00afc4e2ce6378ecf1e15b0842fb4cfbaf05c6686ea9
  says: the code holds the EIP-712 domain separator of DevegasClaim 1.0.0, chain 1, at this address
  for:
  - notes
- id: sel-claim
  selector: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: claim(uint256,address,address,uint256,uint256,bytes)
  says: the code has claim
  for:
  - notes
- id: sel-setsigner
  selector: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - notes
- id: sel-withdraw
  selector: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: withdraw(address)
  says: the code has withdraw
  for:
  - notes
- id: claim-compare
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 76
  - 77
  has: if (ECDSA.recover(orderHash, _signature) != signer)
  says: claim reverts unless the ECDSA recovery of the signed claim is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim-pay
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 82
  - 85
  has: if (!IERC20(_token).transfer(_account, _amount))
  says: a valid claim transfers the signed amount of the signed token to the signed account and marks the order
    used
  for:
  - what
- id: ecrecover
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: zero-revert
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature
  for:
  - what
- id: setsigner-src
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 101
  - 103
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
- id: withdraw-src
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 90
  - 99
  has: function withdraw(address _token) external onlyOwner {
  says: the owner can withdraw all ETH or the whole balance of any token without a signature
  for:
  - evidence-3
  - whose
- id: sim-ok
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  data: '0x3aed84550000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004187b30f640d54f01638113b618d878f83efb307df7da71768c65cf7874e6cc0c00ca8c6e25d3cb0c8efe703f3274d8c34c1f7ff39afc6a5967ca19d5c2845a7981b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  says: with the signer slot set to a test key and a token that accepts transfers, a claim signed by that key succeeds
  for:
  - evidence-1
  - what
- id: sim-bad
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  data: '0x3aed84550000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004142e36545343749441b98160d7736e3f2782a40205be6faa243f2d0d0111bc7b32a6b6116a4357a6d72de4707503f602a9f408315b00c5ca37a5d8563bc99b4c01b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0x1111111111111111111111111111111111111111':
      code: '0x600160005260206000f3'
  reverts_with: '0x8baa579f'
  says: the same claim signed by another key reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: sim-real
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  data: '0x3aed84550000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004187b30f640d54f01638113b618d878f83efb307df7da71768c65cf7874e6cc0c00ca8c6e25d3cb0c8efe703f3274d8c34c1f7ff39afc6a5967ca19d5c2845a7981b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: 'without the override the test key''s claim reverts with InvalidSignature: only the stored signer''s signature
    counts'
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  slot: '0x3'
  is: '0x0000000000000000000000008f5f374de5c0f1c60656d4d750b706c6cb92aef6'
  says: storage slot 3 holds the signer 0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6
  for:
  - notes
- id: signer-before
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: signer()(address)
  is: '0x40f7023797283097b4c102dfce33c40f3e26a9d5'
  at: 23596728
  says: the signer was the deployer at block 23,596,728
  for:
  - evidence-2
- id: signer-after
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: signer()(address)
  is: '0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6'
  at: 23596729
  says: the signer became 0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6 at block 23,596,729
  for:
  - evidence-2
- id: setsigner-tx
  tx: '0x52772296faa68d5931849804b5f6131f80d987b2504b10c886a05e916825f6a9'
  to: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  ok: true
  says: the deployer's setSigner call to this address succeeded
  for:
  - evidence-2
- id: owner-before
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: owner()(address)
  is: '0x40f7023797283097b4c102dfce33c40f3e26a9d5'
  at: 23596806
  says: the owner was the deployer at block 23,596,806
  for:
  - evidence-3
- id: owner-after
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: owner()(address)
  is: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  at: 23596807
  says: the owner became 0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd at block 23,596,807
  for:
  - evidence-3
- id: transfer-tx
  tx: '0xe725de2cbf8c27ba73adb4d52d0d892ff7297ce222d4e0acb8ad39c26af58b34'
  to: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  ok: true
  says: the deployer's transferOwnership call to this address succeeded
  for:
  - evidence-3
- id: signer-now
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: signer()(address)
  is: '0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6'
  says: the signer is 0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6 at the block
  for:
  - notes
- id: owner-now
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  fn: owner()(address)
  is: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  says: the owner is 0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd at the block
  for:
  - justification
  - whose
- id: signer-eoa
  code: '0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6'
  is: 0
  says: the signer has sent no transaction by the block
  for:
  - what
- id: owner-eoa
  code: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  is: 0
  says: the owner has sent no transaction by the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - what
- id: owner-setsigner
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  from: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  says: setSigner from the owner succeeds at the block
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  for:
  - action
  - evidence-2
  - justification
- id: other-setsigner
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  from: '0x40f7023797283097b4c102dfce33c40f3e26a9d5'
  reverts_with: '0x118cdaa7'
  says: setSigner from any other account, here the deployer, reverts with OwnableUnauthorizedAccount
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
- id: owner-withdraw
  call: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  from: '0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd'
  says: withdraw from the owner succeeds at the block
  data: '0x51cff8d90000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  for:
  - evidence-3
  - whose
- id: here-before
  code: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  is: empty
  at: 23589286
  says: no code at this address at block 23,589,286
  for:
  - notes
- id: here-at
  code: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  is: contract
  bytes: 4634
  at: 23589287
  says: this TokenBank was created at block 23,589,287
  for:
  - notes
- id: name-src
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  line: 16
  has: contract TokenBank is Ownable,ReentrancyGuard {
  says: the verified source of this same build names the contract TokenBank
  for:
  - name
- id: first-before
  code: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  is: empty
  at: 23244262
  says: no code at the first copy at block 23,244,262
  for:
  - notes
- id: first-at
  code: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  is: contract
  bytes: 4634
  at: 23244263
  says: the first copy was created at block 23,244,263
  for:
  - notes
- id: first-owner
  call: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  fn: owner()(address)
  is: '0x40f7023797283097b4c102dfce33c40f3e26a9d5'
  says: the deployer owns the first copy at the block
  for:
  - notes
- id: first-signer
  call: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  fn: signer()(address)
  is: '0x40f7023797283097b4c102dfce33c40f3e26a9d5'
  says: the deployer is the first copy's signer at the block
  for:
  - notes
- id: ctor-src
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 29
  - 31
  has: signer = msg.sender;
  says: the constructor makes the deployer both owner and signer
  for:
  - notes
- id: recover-gas
  bytecode: '0x298dad0b1fe7d059162ed6940ddd43c91d0e990c'
  has: 5f6001888888886040515f8152602001604052604051610beb94939291906111a1565b6020604051602081039080840390855afa15
  says: the code pushes the precompile address 1 and calls it with STATICCALL right after GAS, forwarding all remaining
    gas
  for:
  - notes
- id: oz-version
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0)
  says: the ECDSA library is OpenZeppelin 5.1
  for:
  - notes
- id: order-unused
  source: '0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2'
  file: contracts/MyToken.sol
  lines:
  - 79
  - 80
  has: if (orders[_order_id])
  says: claim reverts when the order was already used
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
- who: r-298dad0b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenBank 0x298d (added in review; the later copy, code matching the verified first copy 0xd2f4
    except its domain separator): a token claim pays only when the ECDSA recovery equals the stored signer 0x8f5f
    (no code), set at block 23,596,729; a zero recovery reverts ECDSAInvalidSignature. Dormant: holds no ETH; the
    owner 0x1a02 (since block 23,596,807; no code, presumed live) can fund it and setSigner. Evidence executed.
    INFORMATIONAL PQ-17, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified claim code and pinned checks establish ECDSA-only operator authorization and owner signer rotation; no duplicate or equivalent user exit exists."
  claims: "9550b121ba29b1b843255c72f094b512a18d4ae95e08e92fee8af0d0fd72aa83"
related: []
---

## What happens

This TokenBank pays a token claim only when its stored signer signed it with ECDSA. If the signer's account takes real code, every claim reverts; an EIP-7702 delegation keeps working. It is dormant: it holds no ETH, and its owner and signer have sent no transaction.

## Evidence

- [claim](https://etherscan.io/address/0x298dad0b1fe7d059162ed6940ddd43c91d0e990c#code), verified as a match of TokenBank 0xd2f4, reverts unless the ECDSA recovery is the stored signer; a simulation here agrees.
- The deployer [set the signer](https://etherscan.io/tx/0x52772296faa68d5931849804b5f6131f80d987b2504b10c886a05e916825f6a9) to 0x8f5f374de5c0f1c60656d4d750b706c6cb92aef6 at block 23,596,729; the owner can replace it.
- [Ownership](https://etherscan.io/tx/0xe725de2cbf8c27ba73adb4d52d0d892ff7297ce222d4e0acb8ad39c26af58b34) passed to 0x1a02cdb3621be275302c9aa67dd89f7e0c14a0fd at block 23,596,807; its withdraw takes any balance out.

## Reviewer notes

### Mechanism

Its source is verified as a match of the TokenBank at 0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2: it carries that contract's compiler metadata hash (same source and build), and its code holds the domain separator of this address. claim(order_id, account, token, amount, timeout, signature) hashes the order under EIP-712 (DevegasClaim 1.0.0), recovers it with OpenZeppelin ECDSA 5.1 (ecrecover with all gas forwarded) and reverts with InvalidSignature unless the recovery equals the stored signer (slot 3); it then checks the order is unused and transfers the token to the account. A signer whose account takes real code recovers as zero under EIP-8151, so ECDSA.recover reverts and no claim pays. setSigner (onlyOwner) replaces the signer; withdraw (onlyOwner) sends all ETH or a token's whole balance to the owner. Simulations at the block with the signer slot overridden to a test key show a claim signed by that key succeeds and one signed by another key reverts with 0x8baa579f; setSigner and withdraw succeed from the owner and setSigner reverts with OwnableUnauthorizedAccount from the deployer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim compares only the ECDSA recovery with the stored signer (TokenBank lines 76-77) and has no other branch.
- Ruled out: a direct path: claim has no way to pay without the signer's signature; the owner's withdraw moves funds to the owner only, not to claimants.
- Ruled out: the first copy 0xd2f47e47b08598c2a4dadf3564d3b6e0cd05dfa2: created at block 23,244,263; the deployer 0x40f7023797283097b4c102dfce33c40f3e26a9d5 is both its owner and its signer at the block, as its constructor sets them, while this address's owner and signer are other accounts. It is a separate row.
- Ruled out: a fault without anyone migrating: the recovery's STATICCALL to the precompile at address 1 forwards all remaining gas (GAS right before STATICCALL), so the higher recovery price fixes no gas amount here.
- Ruled out: a voucher another party already acted on: the owner can, without anyone migrating, replace the signer, which voids every claim the old signer signed, or withdraw the balance that pays claims.
- Ruled out: an unset or code-holding key: the signer and owner are both accounts without code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
