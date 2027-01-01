Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.137.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798524;
	b=mj03f5kfLaABlJjClLF64b8/f6DVWD+DONUiqI2RlPN1lqGoQOPd8HpYwJzU3Ejo5Xtw
	 5rDD62jwX3w3zEI+acvT2vC8EOBnoDD3Yy5JjO4eGFazuyI0y6yYdNlHGvlMq0S1rX/G7
	 KrxWB5xaghxr6wqaPkyx37Qrkq6IyHANtqDy8Sv8af6qNy5s95UgsrDpiiSdtJtiroPK5
	 mIgz/Gw4MZdM+e1AUE/4LX1ZIzGtWs1IThCmJ8yeq2zoCMVGk+9f3nrG3Up/VfI/nWioQ
	 PGaxkIHP6W91Y+qV5gkzAsmYH5lfdHsmg0hZQVikglivf96CYC+q+uhadot+7DU9vXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798524;
	h=DMARC-Filter:Received:DKIM-Signature:From:In-Reply-To:Content-Type:
	 References:Date:Cc:To:MIME-Version:Message-ID:Subject:User-Agent:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Pzd3ztSAq8kkJsAFfp4xAQ0h9wGnlPetX4cTEKldFl8=;
	b=ihLnYgHerQg2wbgMCg/ymcXuJc1aV6MCvyNlJ8PebVQ29E5MjbFWACpqopYA1Zavnia/
	 Imz3nen7LVr0wiCsrBFsat/4AEchII04DAGuqWUfnX40Mbat/9mUHlHejU5oeGJ/sZTsj
	 fRpzmLxmUNz5PjG2SvN/87cfnrpPzazqRcnWx8TUBTs8Sl1Jrtxzwrz0+kI2daeB6z410
	 4P0iNkldpwNe6VHRgL51MiU/2B4LOWhLVCISw1HZgEooe0o9gAWlkJzdKaQgfbO5zy0nL
	 dVH4u15c+3dpEBmjoMOAuFcjlBtNwJhnWcvCXt01eZAnNqbqek11gln9TpNkElJMhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parahub.io;
	spf=pass smtp.mailfrom=parahub.io;
	dkim=pass header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=LVaSY1sK;
	arc=none smtp.remote-ip=144.76.137.108
Received: from mail.parahub.io (parahub.io [144.76.137.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E16C606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 10:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E16C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=parahub.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parahub.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=parahub.io header.i=@parahub.io header.a=rsa-sha256 header.s=dkim header.b=LVaSY1sK
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPA id BF4D81E44A8;
	Fri, 01 Jan 2027 10:15:13 +0000 (WET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parahub.io; s=dkim;
	t=1798798514; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Pzd3ztSAq8kkJsAFfp4xAQ0h9wGnlPetX4cTEKldFl8=;
	b=LVaSY1sKmdyFikB3h0gqfqaNHzR3zW2+BBCuZQkUJ7/yfl1CwtnZ43Co8LH6rfWk/QtZxa
	mQnEqZeTr10cA3APV3GLEkkyFCMS9Uqm1V6TEqovWbbXAWxavRAgz1TEFgceXnk15+k/r0
	S5h+If2/7vEQgcDG2wJXstX1f7rbdUCyXJAwfU8ZFQkj2Lg8wmeFvh+CjxI0xvnXjn6IpA
	gvTdmFSeZIDLoJwU9kcmvpmhJHGTjwDzR7Xa9I9JThjO7R3Vs9bdJ4m2xYkbQ6IKGXhIeg
	vI9QDlxFmaPOz0k8kExuwrq9wkPhsOFO99etqzKjrB5NBED0d4aL/4rcQxdMOQ==
From: "Andrey" <norn@parahub.io>
In-Reply-To: <sashiko-outbox-284047@kernel.org>
Content-Type: text/plain; charset="utf-8"
References: <3a140f8f-2549-ac0c-77ac-5152fa42efc9@parahub.io> <sashiko-outbox-284047@kernel.org>
Date: Fri, 01 Jan 2027 10:15:13 +0000
Cc: marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com, sven@narfation.org, b.a.t.m.a.n@lists.open-mesh.org, linus.luessing@c0d3.blue
To: sashiko-reviews@lists.linux.dev
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <31c73666-3069-ea0a-7730-2b027cdcda3f@parahub.io>
Subject: =?utf-8?q?Re=3A?= [PATCH batadv] =?utf-8?q?batman-adv=3A?= keep state 
 consistent when suppressing protocol broadcasts
User-Agent: SOGoMail 5.12.14
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: None

On Tue, 22 Dec 2026 09:09:21 +0000, sashiko-bot@kernel.org wrote:
> - [High] batman-adv: route update before suppression regresses failov=
er
>   and bonding

The review is right about this patch alone:
https://sashiko.dev/#/patchset/3a140f8f-2549-ac0c-77ac-5152fa42efc9@par=
ahub.io?part=3D1

The AI assistant reproduced it in virtual machines. The mesh is a ring =
of
four nodes, A - U - B - O - A.

- When the link A - O is removed, A and O often cannot reach each other=
 for
  7 to 9 seconds. Without the patch it is less than one second.
- In some cases, packets bounce between A and U for 4 to 6 seconds.
- Bonding uses only one of two equal ways.

> Running only batadv=5Fv=5Fogm=5Fmetric=5Fupdate() on suppressed inter=
faces, or
> fixing metric-less router handling in batadv=5Fv=5Fneigh=5Fcmp() and
> batadv=5Fv=5Fogm=5Froute=5Fupdate(), would avoid them.

With the first one, packets can still bounce when U and B have lost ano=
ther
interface before.

The second one avoids these problems. But an outdated metric can still
block the route to O after O was restarted, as in the current code.

This RFC patch handles a router without a metric in
batadv=5Fv=5Fogm=5Froute=5Fupdate(), and it also removes the outdated m=
etric:

"batman-adv: bat=5Fv: drop the metric for suppressed OGMs"
https://patchwork.open-mesh.org/project/b.a.t.m.a.n./patch/7e28b4e9-0b8=
8-1e0e-4593-72abaff41a8d@parahub.io/

With both patches, none of these problems is left in the same tests.

> - [Medium] batman-adv: OGM2 processing on 0-neighbor interfaces slows
>   unicast lookups

Yes, a node with one idle interface keeps three routes for an originato=
r
instead of one. I did not measure the lookups. With both patches it is =
one
route again.

So the two patches belong together.

One loop of about 5 seconds stays possible, when the interfaces of the =
ring
have more than one neighbor. It also happens without any of these patch=
es.

Regards,
Andrey

(Drafted with the assistant, as before.)

