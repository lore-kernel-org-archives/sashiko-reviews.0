Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866162;
	b=DSKVHY5EVo7J0a4f/CwKmgzSmP/ZkTO5DieKUX4iIWt8M9/H5fFNwZYm7nW3MdN+w34z
	 Qc/IFC8vbuT+fDAEh9S/W1xdDFBpJnj8ThuXvP4F74IetabPyTJLXNxvFx+Lq1YW0OEYT
	 usukJNlO6FuY7gy9kRbLqFJKvcrYSodP0tNFDpt2IRu9XHv6lBmYeldHViRcV9WCA16Hk
	 kyD71HJ8naaaOPJk4GFFaTSMsXY3EpJueI983FTuuid9TE6wwQiiJYuc/gDh+/Iku8kQh
	 IaxsgczvN9p9f/QvzXSz5j9HnKmPoEt8Xu4MWHpx1qy7QEJp1n4981SmJsnR/jONmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
	b=1N8nVYcUrwNJmsTK9t+52sX0LpOmnXp6buRC0/ZFUHcM9ufkZBdfgLCizGlapyWXM3jV
	 Co0z7Yn7j+a7Z08jpwAeuZjo7pnoQQQ/djUfbE1kvDhb+0i9nEGuWYm3sxXOf01ph88gn
	 N6Mey7Ccw3V0cmLfeMcEKwdDCwxdf2Gt6C4pCNJaRpGjq8kZ5YlN2qE3FeG4BMZleYRhU
	 5GaQrMMWtC1FoI8oQ7r9/4OaA+1KZN3mb+xtUDN2Pe4PmPjNKEsbiHv+hmE/9vmpCGpvj
	 MGF0Ro60wBAJcohpJ17T8mFx0Ek9r2AbbpMsnWgOAvS+KCx+l7pCYGqCgPs6jX+7j1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="qgB/qonq";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F83606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qgB/qonq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so9937535e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866160; x=1798470960; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
        b=qgB/qonq1d2gi0nLqURZnXJ+KpV5GLHA6pDJ2AFUlU9O2frKe30VR3eSgfP+T518IH
         4V0UPXMyC7J914UuP8QPx2ajcAni7tz/9mEJlhR8pm1Wh7nAqedtEmgg5NIpHNPkBXXQ
         n1WEIyTlUi0pTukLiLo36j/JI7XBbdtBWfm0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866160; x=1798470960;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
        b=eDtXtejCpkYIASGfyFmyxRgYp1l76CQkqwzAd4Vn+cXjEAmZa4jnQ8TZAkqX+zcuAS
         MN/kGPh03GI1ia8AL5UwTi4GBnrid19DrNlmRchRrZJLqcTUqxizUhDL/KxEmk3dnIvK
         ACtpWkR0Jpj09IjTT2i0qpnFdjmPWkcJ2Xbz+QSp4CNwZ/DSG0LN3DIwXmWb5zlrj0hz
         JlVJ35wVnLT57u5DNNfWpItF4YAJo0R4KLRyHqPqEP/Tt2k8uXcVipf/6Hiywqvk+P0C
         YmJ0g+frPEn35KD4D9y/35gvl0c3XdRIlJnSqzVu0ft2Q9Pq5+n1ulXeitG9TwFNcDS7
         dGmA==
X-Gm-Message-State: AB4q+uFnP2eEnq4KizssRSR27lLt7wPKVvY1aUGypUltXGTbTU4UU+4x
	U87uGVgqorCSAtFRoB6N7exc06q/hJCifHi8t7QNJbY/WStiPpsKaNr1favLOKrg2xo=
X-Gm-Gg: AZFdTZeKW4mpHFQZVr03xmN7f4TwdjTx85dDbggdPd5Gx+G31Vow0D/tygqry2xeNol
	hPXNTwbvTywBl8JXQPn6PKvfv6o90LglTcf0oeFQ0np/EsdX7EKviC3Xd8vgDQv/YeO0UHaIjUg
	6N4xjqeXECTjBKV6OLpsxqS6ma7qNA8bLqQUmrGx9wFMT/EJrqllavevJgdLr5QtRGoOlIyZ9XA
	gdspOVkdFjTJYoIEwSTlRa4/R2Hjzq2RzkXkstlcqoP7r/S2l5YsWPKhfvyr5rignDHktMa3/DD
	PQppEAnEdMARxixjXjs6N8XBK0Yu7kzQlUU7yU1PO6VV7c7/evNfl2mAdZtqpb8zXUmHrf8LjGg
	6fcUxiMH4vXPj+hBk1qlDrWUkNGZXOFf1So/ilP2ge24XboTwQMvBHgNYIMmiz8FA2DTm7Loi5S
	/ZOqb2db4RFSMw+5MSvEG0LX9ZKYaRaIbl+gxC0P0wQONn44MscNgjgL86iflYXFai6otuiEkXI
	E3eNrsVIrdBXLbnJE/UlHSDH/70K1CiIq+mGE13ehKf2pZXgiD/XGHv2A5L2Ap0Noi2qhVkKpQy
	dnwEAa0HrjurCpkvIp3rdR6LPYw93fBE1AeDCiiLtX8C5jj0xM1m7jGOIOktcxyFoJ1AUXakpi3
	dUKUaBesIB7c/m6AtB/FTeLI02isakpXyo9OwyrlPNO0ObuykEFqVeKS8WguzLvOhrbnl7Bddwr
	GH51K2aoqZc0tpqtMHlP8phNU8KFcaFDV3L55BT9BzQUKbgPJnyvFPXq3DQm1b7tvHQ75VUe0vC
	FFTEQmhOZM=
X-Received: by 2002:a05:600c:1394:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdb25700d7mr133803215e9.25.1797866159590;
        Mon, 21 Dec 2026 07:15:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm201617655e9.10.2026.12.21.07.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:15:57 -0800 (PST)
Date: Mon, 21 Dec 2026 15:15:55 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Message-ID: <aylCqyo5cLfE7rKl@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
 <axv_ccy3S-cfTG8K@pathway>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axv_ccy3S-cfTG8K@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>A better solution might be to unregister the boot console when
>a real console with the same "name" gets registered.
>
>It should be rather easy. And it looks like the right think
>to do.

That sounds good to me, thanks!

One thought is with the call below the loop the boot console is already
gone by then in the usual case, so this would be for keep_bootcon and for a
real console which isn't the preferred one. Should it happen with
keep_bootcon as well? There a new preferred console starts at the next
record without flushing the boot consoles first, so we'd also have to make
sure that it picks up where the boot console got to.

(This also changes which consoles stay registered, so I'd rather send it as
its own patch than fold it into patch 1, if that's ok with you. The warning
can cover what is left in the meantime.)

Thanks!

Chris
