Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798224158;
	b=gYTfRz8MwAzNMh8DKn8ebW/i6R3KAhQKEUsxQOJezCnlct9uPsT1vox55Md+70XWQSkB
	 61Mkdt2UunSbg0L9JWTNw5saCeH4ktfY8q7yKpQcfEiNOJvbJgscEN/OwCAH7QjwwoQ7n
	 fJI3bMSZLwtd6dfyLbK1bDgO1z4BA4iJFVdiTPFTeSMM/xq6W2c6DJja0T2sRbQPkR/Oy
	 M4F+KilSPC8a/rIsdFuk3CtunOxCAD3pb6WeWL53jSN+/RIsEIZlKoIQcKjmEpftBMx/n
	 MSD6ncJc5IprO26NDGiDIJDjdxm3aqV69DJeqYVwFsxFPkePFfyhxzk1KsVSGdQRncA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
	b=gL/p03AOUUlUJZloAJI4jz0XLSfk3f3x3mHm/0C9b2qjb6DLOONaSVLw1AgmWZaanPJd
	 a8WbYn6qv4SN3MimrXm4PP6+ZxiF4XuBkj2T/jI5LXdgWsjr0eSrRjHI+yrS8qGF2vcTm
	 5s0pVwscC7on7/cneKc0vRvtWhWtlsIl6uiaLYjBjC+oJmUqBUS59f2nPoqy6DXhkUcXX
	 0i4Q+Dbvayj6IhkTE81a2sTXpUti6EEclUn0oCHI2x/0JIXk89fT1KWI2ByI7q21VQuC/
	 StaTrn5kPKC5LD1GQ5DrNFRTzXhpK4D+RN3YRXilZNtI0Wfo3KfaaT3aSGPWfik0kmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tngCMccb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F043C606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F043C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tngCMccb
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso35166137b3.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 10:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798224157; cv=none;
        d=google.com; s=arc-20260327;
        b=PNKltX7gYY5qeDOqURwXDwkJGybvldDxFz02h3pLDS2rzKfQalNQwvkmze7NygsngP
         EwcpLdn6h4+/YZW0AZNnFWdvqqOG+Q36EebUPiG3oMHd1rTnWV7RYN8Chqfw1PtXA7gh
         0izRSJrSE1B+2+nMoiOyr2/jdLvZ8CET56Lbge5YlUNyvU9peH80znsIFah3PfQEOlkf
         4M8htDAvqpv3+cjOcRjkEqdT/vqMkx0jW9C8FPJWje4Y5GMKPRGSLi9UkThgBIgYkVlP
         ErowNUfFpoZzQAseL6WSp4o46teFC5FHcYu1mL2Uta5IJhoQZjJyL6ZTsuziC/b0CLLE
         zDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        fh=rhJWoPq0AH/NhU33sqR/cKlTmLBV4GrBNihw4jdYMW4=;
        b=r85nywEJVZSL+x2sW1FlkfcHYetxPhkRCcFdLElQSdg8hoB/k+P+klsBB7Oc4zg4iy
         eJ1Pzxlua3bPI9+VXImehq3LaqdNP+ixqNt7GZn9YX+1X7RIEYaYLC9ZUKZ5t/7+52Kd
         2gFlln4gR9/BEgPmkYYWXpDI2XiubGw0deeqK/X9GMq4dhHaJ5sIMIgpJ5dPe5uWK+oa
         6KLn57JHWbys+b+/sEqK/9n5/MtunwPktp3YniqLwO7W0YJG0LMQXEyj0zIPD8NNU4Cj
         p8EYq4DyuEr5+k+G97qgfcXawdZJbUpkG3dWnMMB9beiLFm+1EzN66ASxxoURluLiGF3
         w+0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798224157; x=1798828957; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        b=tngCMccbg0GviG7/UXP+QNteITJx1E4EuKiUXa1b96QaY26GQz6xXYySd3aR9Q1gpT
         zYnFFOgODVSUkbDEQXTxUxSAZYfzfArc5nlOmqH7kTKjhPY8MzAsIe2K6PNpP6sEfrgp
         hYyekea6zVyDp8+XtKPJuixpFELUJ0O7ddktt13M0qUhWxQu1Aed87+V4834dkdAJY4/
         3Khn4IctxFxggvwOiwlJ0QZx5pf0LiVkabUnQo/950r3j6MknL3FICcEbx9ZHYWlgJdB
         UEIsk0yx2y8waaSFL5sGfJw9Hm1GcVguvtbFF5n3SIMvXieCobqZa6m/Jhb9o1tk/8xP
         uVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224157; x=1798828957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        b=kgNZ+Dd0oatktBL+8I5YM2Cw8VJaUTrERnceRqKfbcxbEJrfur+MHbFrqFopb2Yr7t
         ITsGMr5frqOg54zq5auTrAGsZIaes0kVSdWmhcFXkVZtX13baEbKQyJV7zE6Dk9PzTKL
         OC+1zCAN2Fc8Di8L+qrnnjEpqykzas80PxbWmb8fLhZmLV6IvXoXsxQJh107hUUR9zet
         +vMNCMANghSNli8X2ayjSbTDotwsZJ17wAhczTs4ay/0a4y7LwIa/W1i5T8e18XnadgU
         /o4FLGQtzBN2yfnuYs79XOtsASSn1E6oYR5xdFLHvUwkzyhPG0qLlt3mbQGMcNxPN3zm
         L1gQ==
X-Gm-Message-State: AB4q+uFVGegCKZf7uTLCRQTQ3fZf8r3yTz8UMrl7uhFaQE4iN5+T5Nke
	bmFIDrA0nLgJOxIevR1nFBUoeN+65TQoOa5Eq5Opu5X5QI1S1I9zXrk9HeXyCVBaRYLeTY7mm6U
	P2fFfX2vA1pzaqryAM9EyQPuntRy5kyDt0w==
X-Gm-Gg: AZFdTZe50cwZcGWbbAA/ziAqtTdcLr9aY2u+yjRLq1yMUaxH5H9ZeW7J7Bp3EmkOtzS
	5mpRbCQV17hcHp4OVLOpL6raiy/gZTCjkZMIwvc3+7ncYNfGH7CRHGiAyXjfkfTiHQ+eHGCn9UZ
	LDFElwyVFERgAoe0oPzil6RNXcIHVTcNAcmNnIZjZeJ7gOWlAdyKHY/iqjtwCh9rVJQYQcTjgBS
	4t9GEKJ+k1ifLGukSg2kk4gi6N9WRZAq4qKv6dW1mB68q61hVt3H8+arTh6oFh8VNT7In8Y1jBA
	2uu+y6faPWAJO3X1uY2wCj7RXC0cC05/+aXEM1dc9KTOhG+QlqflZcj1ZDlHZUerM/TpzLKJzTF
	IF/fS+0mvqhb3m8W5UM+t9q3ZjYXvmxTo6sl8JO/ZG6bhpMF2ap+mb0BOCtczD9VuEaOX1vLNbR
	f97n360spbMvV7D3E=
X-Received: by 2002:a05:690c:ec5:b0:8b9:421:793e with SMTP id
 00721157ae682-8b919217930mr41912307b3.18.1798224157030; Fri, 25 Dec 2026
 10:42:37 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212093203.2754918-1-haojiang@stu.pku.edu.cn> <sashiko-outbox-265340@kernel.org>
In-Reply-To: <sashiko-outbox-265340@kernel.org>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Fri, 25 Dec 2026 19:42:26 +0100
X-Gm-Features: Aa3M54rGzD9xci4s9Or-T0wRT8gWXEUpPP4uBza2F5tBGlLtzyeVLY6ItXb_w8w
Message-ID: <CAFBinCA46ojkow=c9i_hbrZFa1D5wx11wVTELCOuMohEGzdTqQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: disable the IRQ before disabling the clocks
To: sashiko-reviews@lists.linux.dev
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>, linux-amlogic@lists.infradead.org, 
	neil.armstrong@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:57=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
[...]
> Would switching host->pclk to devm_clk_get_enabled() fix the root cause
> more cleanly?
Yes, that's the way to go. Please re-send using the approach suggested
by Sashiko.
