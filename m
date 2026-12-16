Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433252;
	b=tP2nyMoibGoA+vi96JIqDukZXKXiPluANoD+mzu/KC0GM/t35hMpvkcHllt1XJXmYmLd
	 ir3xDcbouPWowPgfoZqkoNeimAX9Zf526eQVRpBJEBVblupuHVpthhUYiCv6tAxF0lloq
	 KFaCN22srs/hU2jpA59AIyEYKzkkh9p/M2bZAUnMrfmFxCvL9ZuLrLY0tKhzNeSdV5Nz1
	 mPkehzA9PpVK87U13vDRzN7j/aQ8KicihfXpnTEpGtjtPRe++2gIzVidahfvRA7iWAn/l
	 ykX5UBhKFB8VF/wQ8GF/OYTsd93ewpa+2UgtAGT/0grR6u/vVvUYVm9kVdmm6dPpm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433252;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=am22dICjHxWvKeDuV1HY5F4Vb/J3DjKpSDxD77SrQwU=;
	b=rif5x4bGGh/oTsllD38hGQUDhZVG2S+XNK03u1TZTrwVIc2DxHm/xw1j32fFvO0LgYd9
	 eQ8dwwbXGs07XW+M7Wu38jH21CqVvBhv/dVUtoTwHllFfhArrgvqegogWnImipY9Dpwud
	 4lypMxbOZE+ZFsBQCzwt8NQ7K2kw6TU3juSLpd60RHsFroSsCSNYFK8VgK8fkhjch4XcG
	 3WVXKYCZGclXO+MDqLuzmndA/Cgl2KKIJ7+YHLHKjsZch9IOiA7rh7WhUlPo8K8GItjrh
	 2BJRjxvVc6cdNfOeW9LDhN0YVkMMG5ZuB+G9ulpzex82hGrEH/CHd+rAMemUyNa/r+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VCBwhqhE;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CDC606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CDC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VCBwhqhE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 155FA4E419DC;
	Wed, 16 Dec 2026 15:00:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6CDA60887;
	Wed, 16 Dec 2026 15:00:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 58C53103C1F22;
	Wed, 16 Dec 2026 16:00:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433247; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=am22dICjHxWvKeDuV1HY5F4Vb/J3DjKpSDxD77SrQwU=;
	b=VCBwhqhEEwHxWhn9tCbU/WfEVcbwMfaGkXJNJ3bnPNctBYbe1a9LPnYsi37EEMvd36US5G
	8U//DVJDXVnVegHYOO/VCzW2CLJGfs8vdCHpftC+TDm48umnbF28EHH1KoqQ0qzsxDu/dd
	5i2OaIeEsiev2VFd/6xReMKBfuOkR1K9ZtgQSVVxZzq1RDqY7DSeSAPeIPf6XedUX3aBDs
	GECxJop67CfCGdKfIQXeX0FNdBwK6QvR6O45LZ/tkwf+oWkiwjCNjVhd0gqnI5TtjDy50p
	QgbA9LSz1GrhNR7rXaSJ3ro3YTnqK6j0YtHc85GsWIpPTWNnlTMcwci8EO7QhQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Kees Cook <kees@kernel.org>,
  Tony Luck <tony.luck@intel.com>,  "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,  WeiXiong Liao <gmpy.liaowx@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
In-Reply-To: <20261216142836.712601-2-aambrozewicz@nvidia.com> (Adrian
	Ambrozewicz's message of "Wed, 16 Dec 2026 15:28:37 +0100")
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com>
	<sashiko-outbox-273072@kernel.org>
	<20261216142836.712601-2-aambrozewicz@nvidia.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:00:43 +0100
Message-ID: <87zeu58e3o.fsf@bootlin.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Adrian,

On 16/12/2026 at 15:28:37 +01, Adrian Ambrozewicz <aambrozewicz@nvidia.com>=
 wrote:

> On Wed, Dec 16, 2026 at 01:33:43PM +0000, sashiko-bot@kernel.org wrote:
>> - [High] mtd: mtdpstore: missing mandatory Signed-off-by trailer
>> - [Low] mtd: mtdpstore: missing Fixes trailer for commit 78c08247b9d3
>
> Thanks for the review. The mail is a bug report and the diff a draft,
> so neither tag is there. Line numbers below are at v7.4-rc6.

Thanks for the bug report, maybe someone will pick this up, but since
this has already been through a number of cycles on your side, why not
submitting a proper series? I don't mind if not all issues are resolved,
but the ones that you can fix are welcome. Yet, as you point out, a
proper committed fix is required.

Thanks,
Miqu=C3=A8l
