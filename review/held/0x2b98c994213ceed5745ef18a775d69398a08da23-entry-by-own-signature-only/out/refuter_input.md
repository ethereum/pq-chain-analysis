# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Cyan private sales refuse sellers whose accounts take real code

Contract: CyanPrivateSales 0x2b98c994213ceed5745ef18a775d69398a08da23 · project cyan
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code)

Why this severity: Breaks only if a seller moves its account to real code; the items move seller to buyer, so nothing is held here.

What happens: Cyan's private sales contract completes a sale only with the seller's ECDSA signature of the offer, recovered to the seller's own address. A seller whose account takes real code can no longer sell here; an EIP-7702 delegation keeps working. Items move straight from seller to buyer.

What the team can do: Tell sellers to finish private sales before their accounts take real code; an upgrade can add an ERC-1271 path.

Evidence:
- [verifySellerSignature](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) recovers the offer's signature with ECDSA and requires the seller named in the sale; buy always calls it.
- [The contract's code](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) has no ERC-1271 check, so a seller with real code has no other way to sign.

# Sentences of What happens

- what-1: Cyan's private sales contract completes a sale only with the seller's ECDSA signature of the offer, recovered to the seller's own address.  (checks: seller-recover, buy-gate, team)
- what-2: A seller whose account takes real code can no longer sell here; an EIP-7702 delegation keeps working. Items move straight from seller to buyer.  (checks: seller-recover, no-1271, no-1271-legacy, item-move, eth-open)

# Other parts and their checks

- evidence-1: checks seller-recover, buy-gate
- evidence-2: checks no-1271, no-1271-legacy
- justification: checks seller-recover, item-move
- action: checks seller-recover, no-1271, proxyadmin-owner
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "cyan"}

# The author's checks, as run

- [ok] seller-recover: the offer's signature is recovered with ECDSA and must equal the seller named in the sale
    {"source": "0xa300c891157803e72370d15a30ccedffc7153142", "file": "contracts/main/CyanPrivateSales.sol", "line": 293, "has": "if (signedHash.recover(signature) != item.sellerAddress) {"}
    found: contracts/main/CyanPrivateSales.sol lines 293-293: if (signedHash.recover(signature) != item.sellerAddress) {
- [ok] buy-gate: buy checks the seller's signature before moving the item
    {"source": "0xa300c891157803e72370d15a30ccedffc7153142", "file": "contracts/main/CyanPrivateSales.sol", "line": 128, "has": "verifySellerSignature(item, signature);"}
    found: contracts/main/CyanPrivateSales.sol lines 128-128: verifySellerSignature(item, signature);
- [ok] item-move: the item moves from the seller to the buyer within the sale
    {"source": "0xa300c891157803e72370d15a30ccedffc7153142", "file": "contracts/main/CyanPrivateSales.sol", "line": 130, "has": "transferItem(item, item.sellerAddress, mainAddress);"}
    found: contracts/main/CyanPrivateSales.sol lines 130-130: transferItem(item, item.sellerAddress, mainAddress);
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xa300c891157803e72370d15a30ccedffc7153142", "has": "1626ba7e", "absent": true}
    found: absent in 10,557 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xa300c891157803e72370d15a30ccedffc7153142", "has": "20c13b0b", "absent": true}
    found: absent in 10,557 bytes
- [ok] eth-open: ETH is a supported currency at the block, so sales are open
    {"call": "0x2b98c994213ceed5745ef18a775d69398a08da23", "fn": "supportedCurrency(address)(bool)", "args": ["0x0000000000000000000000000000000000000000"], "is": true}
    found: True
- [ok] proxyadmin-owner: the proxy's admin contract is owned by a live account that can upgrade it
    {"call": "0x891222addfaf54ab043152e651d7908433941374", "fn": "owner()(address)", "is": "0xdF57686394c637e38c05e595DF31c58D25d8e50C"}
    found: 0xdf57686394c637e38c05e595df31c58d25d8e50c
- [ok] team: the author line names the Cyan team's own domain, usecyan.com
    {"source": "0xa300c891157803e72370d15a30ccedffc7153142", "file": "contracts/main/CyanPrivateSales.sol", "line": 28, "has": "/// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>"}
    found: contracts/main/CyanPrivateSales.sol lines 28-28: /// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>
