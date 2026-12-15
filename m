Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369220;
	b=qovIo8HI2G1qIxxqA50gkiX6vj+Es0APv6mhmXByS58o3A+zxXhlvAIgcUnWh8FBXbhK
	 CfsA4DgSUf890HAegKH3axEI88wVuZ7utJjRfo4sTaac1o+/GFCYiiF+uQpGmwjMxbDW1
	 1qvUjuMTriLx+2UP3fAbK4ot9w2KXfMvHla4D4JCbjSnBNVV30otz31nYoQ4i67UT0sPU
	 mnqm4sajpRShvZQ8uTECwC8T3ofy//uZsUZYkpOzLuPbCwtaF+h6kjzgfC1KcQXyxYuGN
	 0Hj7Ej+fXDo4m12sMdfm9/aB881lraCt3Ga9RP75nNxi6/I38ooZiJ9Qgrb1rZSThDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Subject:
	 From:Cc:X-Mailer:References:In-Reply-To;
	bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
	b=b9GJDx4Xk0n8HhRJh+qCfPPsbCmmdkraoxaH//wbPndqDAFIl/FdKS9YCwbYviw8evI/
	 ehRpEnuEm3V0HbpPArcOC0YhfIBcuqqTOQo9UONrt+8jjsQvoiGA0HMVtrxe0RH70y3MH
	 6xOsi4mVP8RX2KWcxHSauITNnNi9kJu5jbmfFqw+xVkZgpcckzWsvt/zLB/RwIo1sXgeH
	 T0y/NV6luVel3Yw4mOfnWv4nNDDIgurb17G5RLN+vM5598pRE4wRJqhCKWpKLZdv+hnTt
	 4P0MjvzuyLZRNNI+cv8p4HHNuwKMQ0pmApzJPwRUSKNdPpu/Hy2D6E3BQ5PfAHY8zJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=caa264GF;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1E4606A33E
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1E4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=caa264GF
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce13249fff8so828377a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369219; x=1797974019; darn=lists.linux.dev;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=caa264GFMXnah6mTRFSuxNnI1panhgFXhzw4HcWCsqlxlBGEOUSAImfd4udy78qJm1
         h6/2VqUe8SJZNzJcZ1zST732X40C1KvgBP5Iowo/+jA34TC9GHJuRV82QigfAVuUFSP6
         IOir4+EFtVSUZbsmPiMcyXviAaddknWfwXA2k+Rndw86uxI6lnwc8Q6sJJop0KORDsXI
         wDaa2pfXJAP6o0hGXzwa7ryAhyuZiCHXr/V7bGgWWlzY9MQqmqc8YNk3Gyg5/4MAKgXQ
         2rM++yc+4XHcN+qHQPkiPhVj3C1THCFcF2sl2VcL4f+mkwNgB0i9CGujjcaWR083L9gD
         GLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369219; x=1797974019;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hL0eXJVhF5Nw/TVp3APe3kvMsMfOXCi6o5aebWk/mrk=;
        b=dJULB+Iovd9zNZH3BpB3sLYXMdkwxiW9LMATIdjKbSUklMycJ19XugEZc2b91qKs9M
         RUkUXdPGK8kvbUr90eEZWuPzil4Tx/nq27JC8JXERsIGdpoaInhu+P5aH8jyhdS74DDU
         jCo0/MVG2qgTwZH3zBt4Isi/6+gHoEReIg/O3A7iRqRBD0uE42AzcvH36VFF8K4dv3ui
         Ydt9+TjlrX0BbU9Hm5QfIAEdeK9iOxvqobemQ1pEbqjB4TNr6tFmT3I1vnPzqm+nvBoZ
         0SDmvLdUV89NztGEObnMXIAx/SLxQGBeBr7MpKlW+62aWE3h1Na+wc6bXqbNXHz5abUU
         dEKQ==
X-Gm-Message-State: AB4q+uE32z/XmdDf6gTsBA6LqYv4fWkUnhW+qMmIfBPZY0imCojcJEQm
	Z/pBJPY1pIvlbB5aFrJ60XH5jXIqmh6oTxrXyJnjpSI808Ibxi3chYGFJyLkmcNVcQaJ6DNfN94
	5Zh2g+g==
X-Gm-Gg: AZFdTZehLNuBuTnaojDQQ2Z+CwNJGEICSFeAqEt1cQgmuAZ5ij0irHyYCguUAWYZ4hv
	CiVFv3Z/nBBtdPPspAxsh38/yWCiNcIHo+AhA+QvN8RK2+HJoyOv6tJ50XwPiyX8JvvvAOhkTxD
	ybLHL9R/svK39Z/9Ea7Cf6jlW8MKTKhHPYT51CL0mc1Ww/GW7VhuKyS+T6DeQqSL2jzL7dYfJ7D
	R91YZnDs6DNPNh7hySNjocT/5xDdrtK5ahOq1fNu5tSbvIiNAk7sX02Djk5tpZxAFXHrYCLqP1O
	0y95snh7TWVAfQWymRks0YK3zylX5eyTj5x15+CAwZ+AEUgJG5vL+WSgEOz16XLDVwt0q63oEG5
	pjcKQphBeoxhYvjNtYPcLzWatEJk4rcrmW+mfPD7lPrmQ1YSYqzQz9ElmUQJQc+3Yu1FD+Wmylt
	xZ9u991wWVakZ7op+ghij7I+nI8wgE8og9kFR4/xQ2ghdJkD05sSmYawxZNy+I/ai+5v37mToBd
	K0FrKXExrwz4ooNmysbB6YEZTS1SciytYAyGOiF3d4a+S6TQYfnxBvkuxBNUlcBy0tjf2dm8JuB
	D+5TQmyZBSUI+NWdvjr0Yw6YeZj0ngJWRbpJD84Dw1Zukq3qp5cuAm7esbmmniN38P05Kew8fgT
	gmAD3zSOajQ==
X-Received: by 2002:a05:6a21:398c:b0:424:6b15:6a74 with SMTP id adf61e73a8af0-4285fd9d209mr59896637.39.1797369218587;
        Tue, 15 Dec 2026 13:13:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm342497a12.2.2026.12.15.13.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:13:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:37 -0800
Message-Id: <DNLM7NDCMQ4M.1EBKWQ5GYVPOV@google.com>
To: <sashiko-reviews@lists.linux.dev>, "David Matlack"
 <dmatlack@google.com>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH v2 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
Cc: "Pasha Tatashin" <tatashin@kernel.org>, "Mike Rapoport"
 <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
X-Mailer: aerc 0.21.0
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-2-dmatlack@google.com>
 <sashiko-outbox-269285@kernel.org>
In-Reply-To: <sashiko-outbox-269285@kernel.org>

On Mon Dec 14, 2026 at 10:45 AM PST, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] liveupdate: module UAF and FLB leak on
>   liveupdate_unregister_file_handler()
> - [Medium] liveupdate: FLB refcount underflow race in
>   liveupdate_register_file_handler()

The first one is not introduced by this patch, but the second one is, at
least in practice.

> Can exporting liveupdate_register_file_handler() to modules cause an FLB
> refcount underflow while a module is attaching its FLBs?

The file handler should not expose files that it can preserve to
userspace until it has registered its FLBs.

In v3, the test driver in this series will register the misc device that
hands out device files last in its init function.

> Can calling liveupdate_unregister_file_handler() on a failing module_init=
()
> path leave dangling luo_file->fh pointers to a freed module?

A file handler should not unregister while files still reference it;
that would be a bug in the file handler. For modules, the reference
that luo_preserve_file() and luo_file_deserialize_one() take on the
owner already prevents rmmod while there are files.

But there is one gap, and exporting these functions does open it up: a
failing module init racing with incoming deserialization.

liveupdate_register_flb() requires the handler to be registered and can
fail, and if userspace opens /dev/liveupdate for the first time in that
window, LUO can link an incoming file to the handler without the handler
knowing. The same window also lets an incoming file be linked to the
handler before its FLBs are registered. Built-in handlers cannot hit
this, since they register before userspace starts.

This requires userspace to open /dev/liveupdate for the first time while
a handler module is still loading, and vfio-pci and iommufd need these
exports anyway, so I don't think it is a reason to drop this patch. I
think it is best fixed in the LUO core, e.g. by letting a handler attach
its FLBs before it becomes visible to LUO, and by WARNing if a handler
is unregistered while files still reference it.
