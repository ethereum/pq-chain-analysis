---
id: vaultmanager-9ff1db30-entry-by-own-signature-only
format: 2
title: Depositors whose accounts take real code can no longer lock tokens with Poolz
status: confirmed
severity: INFORMATIONAL
justification: Works until a depositor's account takes real code; another account can still pay, and withdrawals
  stay open.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  name: VaultManager
  project: poolz
  code: verified
  code_url: https://etherscan.io/address/0x9ff1db30c66cd9d3311b4b22da49791610922b13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7f1f00b13f4c3d818f052498902067ab91a3a66'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to lock tokens before their account takes real code; later, another account can pay if their
  new code accepts NFTs.
evidence_level: source
checks:
- id: safe
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultManager.sol
  lines:
  - 33
  - 53
  has: _checkData(_from, dataToCheck, _signature),
  says: safeDeposit requires the signature check to pass for _from, then takes _from's tokens
  for:
  - evidence-1
  - what
- id: take
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultManager.sol
  line: 68
  has: IERC20(_tokenAddress).transferFrom(_depositFrom, vaultAddress, _amount);
  says: _deposit moves the tokens from the named payer into the vault with transferFrom
  for:
  - evidence-1
- id: bytoken
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultManager.sol
  lines:
  - 18
  - 31
  has: vaultId = _deposit(_tokenAddress, _amount, trustee);
  says: depositByToken, the deposit function without a signature, takes the tokens from the trustee, not from a
    user
  for:
  - evidence-1
- id: rec
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/SignCheck.sol
  lines:
  - 11
  - 26
  has: success = signer == from;
  says: the signer is recovered with ECDSA and must equal the payer; there is no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no gas amount fixed
  for:
  - what
- id: gate
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultState.sol
  lines:
  - 22
  - 25
  has: 'require(trustee == msg.sender, "VaultManager: Not Trustee");'
  says: the deposit and withdrawal functions accept calls from the trustee only
  for:
  - notes
- id: trustee
  call: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  fn: trustee()(address)
  is: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  says: the trustee at the block is Poolz's LockDealNFT contract
  for:
  - project
  - what
- id: notme
  call: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: depositByToken(address,uint256)(uint256)
  args:
  - '0x970a341b4e311a5c7248dc9c3d8d4f35fedfa73e'
  - '1'
  reverts_with: 'VaultManager: Not Trustee'
  says: a direct call by a user to depositByToken is refused
  for:
  - notes
- id: nftsafe
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 44
  - 62
  has: vaultManager.safeDeposit(token, amount, from, data);
  says: the trustee passes the payer and its signature on to safeDeposit
  for:
  - what
- id: nftdirect
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 25
  - 42
  has: vaultManager.depositByToken(token, amount);
  says: the trustee's deposit without a signature is open to approved contracts, and deposits tokens the trustee
    holds
  for:
  - notes
- id: nftrefuse
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: mintAndTransfer(address,address,uint256,address)(uint256)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x970a341b4e311a5c7248dc9c3d8d4f35fedfa73e'
  - '1'
  - '0xe18542a10b8a2b48bc8f1a18fa77613d2a1b2d67'
  reverts_with: Contract not approved
  says: a direct call by a user to the trustee's deposit without a signature is refused
  for:
  - notes
- id: timed
  source: '0xe18542a10b8a2b48bc8f1a18fa77613d2a1b2d67'
  file: contracts/LockDealNFT/contracts/SimpleProviders/Provider/BasicProvider.sol
  lines:
  - 21
  - 35
  has: lockDealNFT.safeMintAndTransfer(addresses[0], addresses[1], msg.sender, params[0], this, signature);
  says: TimedDealProvider's createNewPool, open to anyone, names its own caller as the payer and passes the caller's
    signature
  for:
  - evidence-2
  - what
- id: timedok
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: approvedContracts(address)(bool)
  args:
  - '0xe18542a10b8a2b48bc8f1a18fa77613d2a1b2d67'
  is: true
  says: TimedDealProvider is approved at the block
  for:
  - evidence-2
  - what
- id: timedno
  selector: '0xe18542a10b8a2b48bc8f1a18fa77613d2a1b2d67'
  fn: mintAndTransfer(address,address,uint256,address)
  absent: true
  says: TimedDealProvider's code does not hold the selector of the trustee's deposit without a signature
  for:
  - notes
- id: lock
  source: '0x6c6f6d7ec412efef553f5d2f273a72f872a67ceb'
  file: contracts/LockDealNFT/contracts/SimpleProviders/Provider/BasicProvider.sol
  lines:
  - 21
  - 35
  has: lockDealNFT.safeMintAndTransfer(addresses[0], addresses[1], msg.sender, params[0], this, signature);
  says: LockDealProvider's createNewPool, open to anyone, names its own caller as the payer and passes the caller's
    signature
  for:
  - what
- id: lockok
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: approvedContracts(address)(bool)
  args:
  - '0x6c6f6d7ec412efef553f5d2f273a72f872a67ceb'
  is: true
  says: LockDealProvider is approved at the block
  for:
  - what
- id: lockno
  selector: '0x6c6f6d7ec412efef553f5d2f273a72f872a67ceb'
  fn: mintAndTransfer(address,address,uint256,address)
  absent: true
  says: LockDealProvider's code does not hold the selector of the trustee's deposit without a signature
  for:
  - notes
- id: dispok
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: approvedContracts(address)(bool)
  args:
  - '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  is: true
  says: DispenserProvider, the pool contract of the cited deposit, is approved at the block
  for:
  - notes
- id: dispno
  selector: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  fn: mintAndTransfer(address,address,uint256,address)
  absent: true
  says: DispenserProvider's code does not hold the selector of the trustee's deposit without a signature
  for:
  - notes
- id: tx
  tx: '0xd407cf0ef781ccb74b4dec9bff1a2f30fadbc0dcf298f21d77592b5c20deec98'
  to: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  ok: true
  says: a deposit made through DispenserProvider succeeded
  for:
  - evidence-3
- id: paid
  logs: '0x970a341b4e311a5c7248dc9c3d8d4f35fedfa73e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000994d202ce5643151b4829434fb75635ba2586019'
  - '0x000000000000000000000000655c27af215f9b9b0773e692f5b83a799b74ea2b'
  from: 24046718
  to: 24046718
  count: 1
  says: in that block the token moved from the signer's account to the vault
  for:
  - evidence-3
- id: owned
  logs: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb'
  from: 24046718
  to: 24046718
  count: 1
  says: in that block the new pool was minted to another account than the payer
  for:
  - action
  - evidence-3
  - justification
- id: real
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0x14877c38000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb000000000000000000000000970a341b4e311a5c7248dc9c3d8d4f35fedfa73e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000143b9771a3ce3b16e1ac0000000000000000000000000000000000000000000000000000000000000004174766a8155708674717b7fa2e3ec5fa165957a28aee2f1837e8633e5b579b2e97d628f9fc5981ff3fdd89fb91edf185c0b9f7a9964d8576e41ce92266746ea121b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x994d202ce5643151b4829434fb75635ba2586019'
  at: 24046717
  is: '0x0000000000000000000000000000000000000000000000000000000000000460'
  says: the same call, sent by the signer, returns the new pool's number one block earlier
  for:
  - action
  - evidence-3
- id: other
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0x14877c38000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb000000000000000000000000970a341b4e311a5c7248dc9c3d8d4f35fedfa73e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000143b9771a3ce3b16e1ac0000000000000000000000000000000000000000000000000000000000000004174766a8155708674717b7fa2e3ec5fa165957a28aee2f1837e8633e5b579b2e97d628f9fc5981ff3fdd89fb91edf185c0b9f7a9964d8576e41ce92266746ea121b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  at: 24046717
  reverts_with: 'VaultManager: Only origin can deposit'
  says: the same call and signature from another sender are refused, so the payer must be the signer and the caller
  for:
  - evidence-3
- id: empty
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0x14877c38000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000007352116fc2c7e7ff172d9e7da2f31250e537accb000000000000000000000000970a341b4e311a5c7248dc9c3d8d4f35fedfa73e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000143b9771a3ce3b16e1ac00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x994d202ce5643151b4829434fb75635ba2586019'
  reverts_with: 'ECDSA: invalid signature'
  says: at the block the same deposit with a signature that recovers nothing, as for an account with real code,
    reaches the check and reverts
  for:
  - action
  - justification
  - what
- id: open1
  call: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  fn: isDepositActiveForVaultId(uint256)(bool)
  args:
  - '7'
  is: true
  says: deposits into the current HLS vault are active at the block
  for:
  - what
- id: open2
  call: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  fn: isDepositActiveForVaultId(uint256)(bool)
  args:
  - '1'
  is: true
  says: deposits into the WNE vault are active at the block
  for:
  - what
- id: out
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultManager.sol
  lines:
  - 77
  - 95
  has: vault.withdraw(_to, _amount);
  says: the withdrawal function takes no signature
  for:
  - justification
  - what
- id: nftout
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 85
  - 94
  has: _withdraw(from, poolId)
  says: a pool's holder withdraws by sending the pool token to the trustee, with no signature
  for:
  - justification
  - what
  - whose
- id: outtx
  tx: '0xd7e4edc7ccf1ff14906b6e309ff8fc18c06d7f08f8f92f641d5b4d57415b2a7a'
  to: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  ok: true
  says: a holder's withdrawal by sending a pool token to the trustee succeeded
  for:
  - what
- id: outlog
  logs: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  topic: '0xe5df19de43c8c04fd192bc68e484b2593570925fbb6ad8c07ccafbc2aa5c37a1'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x00000000000000000000000046971fc433d90cf2ff1da4a66abe320dfb0ce3b1'
  - '0x0000000000000000000000001fcce3201d04e22019e06339a18d396639f366e5'
  from: 26408997
  to: 26408997
  count: 1
  says: that withdrawal paid vault tokens to the pool's holder
  for:
  - whose
- id: team
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: baseURI()(string)
  is: https://nft.poolz.finance/metadata/1/
  says: the trustee's metadata address is on Poolz's own domain
  for:
  - project
  - what
- id: self
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: '@ironblocks/firewall-consumer/contracts/FirewallConsumerBase.sol'
  lines:
  - 187
  - 196
  has: Address.functionDelegateCall(address(this), data);
  says: the one delegate-call runs this contract's own code
  for:
  - upgradeable
- id: settrustee
  source: '0x9ff1db30c66cd9d3311b4b22da49791610922b13'
  file: contracts/VaultManager/contracts/VaultManager/VaultControl.sol
  lines:
  - 36
  - 41
  has: trustee = _address;
  says: the owner can replace the trustee
  for:
  - notes
- id: approve
  source: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  file: contracts/LockDealNFT/contracts/LockDealNFT/LockDealNFT.sol
  lines:
  - 74
  - 77
  has: approvedContracts[contractAddress] = status;
  says: the trustee's owner can approve other pool contracts
  for:
  - notes
- id: hook
  call: '0xf5e1d15fdcbb8efc617632dcbacbc74b96a3cca7'
  data: '0x14877c38000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000020000000000000000000000009ff1db30c66cd9d3311b4b22da49791610922b13000000000000000000000000970a341b4e311a5c7248dc9c3d8d4f35fedfa73e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x994d202ce5643151b4829434fb75635ba2586019'
  reverts_with: 'ERC721: transfer to non ERC721Receiver implementer'
  says: the same deposit naming as pool owner a contract that has no NFT receiver function is refused before the
    signature is read
  for:
  - action
- id: ok-builder
  call: '0x5e0bb1ff9003ac3586f039d482d2974a6d7ed781'
  fn: approvedContracts(address)(bool)
  args:
  - '0x39ddee2ee5df625ef91d509ab40e926bbd83cd0c'
  is: true
  says: builder pool contract 0x39ddee2ee5df625ef91d509ab40e926bbd83cd0c is approved by the trustee at the block
  for:
  - notes
- id: no-builder
  selector: '0x39ddee2ee5df625ef91d509ab40e926bbd83cd0c'
  fn: mintAndTransfer(address,address,uint256,address)
  absent: true
  says: its code does not hold the selector of the trustee's deposit without a signature
  for:
  - notes
- id: src-builder
  source: '0x39ddee2ee5df625ef91d509ab40e926bbd83cd0c'
  file: contracts/Builder/BuilderInternal.sol
  line: 61
  has: safeMintAndTransfer(owner, token, msg.sender, totalAmount, provider, signature)
  says: the builder names its own caller as the payer
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ff1db30, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: naming the migrated account as pool owner works only if its new code accepts ERC-721
    tokens, because the pool is minted with _safeMint; add that condition, for example: Tell users to lock tokens
    before their account takes real code; later, another account can pay if their new code accepts NFTs. (the card
    was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Poolz''s VaultManager: users lock their own tokens with their own signature, and no unsigned deposit
    exists for them. Moved from PQ-19 to PQ-21: INFORMATIONAL, liveness, covered, because the pool contracts pass
    their own caller as the payer, so the signer sends the call and can vouch. The census''s third-party does not
    hold. The refuter agreed and corrected the action: a pool owner with code must accept NFTs. Mine: that action,
    with its check, and the builder contract in the notes.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Poolz's VaultManager: users lock their own tokens with their own signature, and no unsigned deposit exists for them. Moved from PQ-19 to PQ-21: INFORMA"
  claims: "e7404e493b766f6b9bf30f139bf7c1eab73eaca6641c40a5663d8377526bc7ed"
related: []
---

## What happens

Users lock tokens in Poolz vaults by calling a pool contract with their own ECDSA signature, which this contract checks. Once a user's account has real code, the signature stops recovering and its deposits fail. Deposits are open at present; withdrawals need no signature.

## Evidence

- [safeDeposit](https://etherscan.io/address/0x9ff1db30c66cd9d3311b4b22da49791610922b13#code) takes a user's tokens only if the recovered signer is that user; the deposit function without a signature takes the trustee's tokens.
- [The timed pool contract](https://etherscan.io/address/0xe18542a10b8a2b48bc8f1a18fa77613d2a1b2d67#code) names its caller as the payer and passes on the caller's signature.
- [A deposit](https://etherscan.io/tx/0xd407cf0ef781ccb74b4dec9bff1a2f30fadbc0dcf298f21d77592b5c20deec98) sent by the signer itself paid for a pool owned by another account.

## Reviewer notes

### Mechanism

A user calls createNewPool on an approved pool contract (TimedDealProvider, LockDealProvider, DispenserProvider). It calls LockDealNFT.safeMintAndTransfer with msg.sender as the payer and the user's signature. LockDealNFT is the trustee, the only account safeDeposit accepts, and forwards both. _checkData hashes token, amount and the payer's nonce, recovers with OpenZeppelin ECDSA and requires the payer; an empty recovery reverts. _deposit then pulls the payer's tokens. Under EIP-8151 a payer whose account has real code recovers as nothing, so its deposit reverts; an EIP-7702 delegation still recovers. The payer sends the call itself, so under the amended text its wallet can vouch in the same transaction: covered, no unfixed. The pool's owner is a separate argument, so an account without real code can pay for it; the pool token is minted with _safeMint, so an owner with code must accept ERC-721 tokens. Withdrawals go by sending the pool token to LockDealNFT and check no signature here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act (the row's old issue): depositByToken takes tokens from the trustee and refuses users; the trustee's mintAndTransfer refuses callers that are not approved contracts. The three pool contracts read (TimedDealProvider, LockDealProvider, DispenserProvider) do not hold its selector. Neither does the builder contract, which also names its own caller as the payer. The refuter found four more approved contracts in the event logs, none with that selector.
- Ruled out: that only a third party can send the checked call (the census reading): the trustee is a contract, and createNewPool passes its own caller as the payer. The same call from another sender is refused.
- Ruled out: locked funds: withdrawByVaultId takes no signature, and a holder's withdrawal is cited.
- Ruled out: a closed path: at the block the cited deposit with an empty signature still gets as far as the signature check.
- Ruled out: a fixed key: the signature is the payer's own. The owner can replace the trustee, and the trustee's owner can approve other pool contracts; neither replaces a payer's signature in safeDeposit.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
